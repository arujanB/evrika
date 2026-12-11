import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../entities/app_settings.dart';
import '../repositories/settings_repository.dart';

/// Прочитать сохранённые настройки.
@injectable
class GetSettings {
  const GetSettings(this._repository);

  final SettingsRepository _repository;

  Result<AppSettings> call() => _repository.getSettings();
}
