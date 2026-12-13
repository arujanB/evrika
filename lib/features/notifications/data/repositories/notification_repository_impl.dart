import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/error/failure.dart';
import '../../../../core/error/result.dart';
import '../../../../core/network/content/content_record_dto.dart';
import '../../../../core/network/content/content_remote_data_source.dart';
import '../../../../core/network/dio_error_mapper.dart';
import '../../../../core/utils/clock.dart';
import '../../domain/entities/app_notification.dart';
import '../../domain/entities/notification_draft.dart';
import '../../domain/repositories/notification_repository.dart';
import '../mappers/notification_mapper.dart';
import '../models/notification_data_dto.dart';
import '../notifications_changes.dart';

@LazySingleton(as: NotificationRepository)
class NotificationRepositoryImpl implements NotificationRepository {
  const NotificationRepositoryImpl(this._remote, this._changes, this._clock);

  final ContentRemoteDataSource _remote;
  final NotificationsChanges _changes;
  final Clock _clock;

  @override
  Future<Result<List<AppNotification>>> fetchNotifications(int userId) =>
      _request(() async {
        final String key = '$userId';
        final List<ContentRecordDto> records;
        try {
          records = await _remote.getContent(
            type: ContentType.notification,
            key: key,
            sortBy: ContentSort.createdAt,
            order: ContentSort.desc,
          );
        } on DioException catch (e) {
          // mockapi: пустая выборка по фильтру → 404.
          if (e.response?.statusCode == 404) return const <AppNotification>[];
          rethrow;
        }
        final List<AppNotification> result = [
          for (final r in records)
            // mockapi ищет подстроку: `key=1` вернёт и `key=10`.
            if (r.type == ContentType.notification && r.key == key)
              ?r.toNotification(),
        ];
        // Сервер уже отсортировал, но порядок — наше правило: держим сами.
        result.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        return result;
      });

  @override
  Future<Result<AppNotification>> markAsRead(AppNotification notification) {
    final AppNotification read = notification.copyWith(isRead: true);
    return _request(() async {
      await _remote.updateContent(
        notification.id,
        ContentDataUpdateDto(data: read.toDataDto().toJson()),
      );
      return read;
    });
  }

  @override
  Future<Result<AppNotification>> create(NotificationDraft draft) async {
    final NotificationDataDto data = NotificationDataDto(
      kind: NotificationCodes.kind(draft.kind),
      link: draft.link,
      orderId: draft.orderId,
    );
    final Result<AppNotification> result = await _request(() async {
      final ContentRecordDto created = await _remote.createContent(
        ContentRecordRequestDto(
          type: ContentType.notification,
          key: '${draft.userId}',
          createdAt: _clock.now().toUtc().toIso8601String(),
          data: data.toJson(),
        ),
      );
      final AppNotification? notification = created.toNotification();
      if (notification == null) {
        throw const FormatException('unexpected notification record');
      }
      return notification;
    });
    if (result is Success<AppNotification>) _changes.notify();
    return result;
  }

  @override
  Stream<void> watchChanges() => _changes.stream;

  /// Запрос → [Result]: исключения не выходят из слоя data.
  Future<Result<T>> _request<T>(Future<T> Function() call) async {
    try {
      return Success(await call());
    } on DioException catch (e) {
      return Err(mapDioException(e));
    } catch (e) {
      // Ответ не в ожидаемом формате.
      return Err(ServerFailure(cause: e));
    }
  }
}
