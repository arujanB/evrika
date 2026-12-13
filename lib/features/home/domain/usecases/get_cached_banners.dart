import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../../../../core/storage/cached.dart';
import '../entities/promo_banner.dart';
import '../repositories/home_repository.dart';

/// Баннеры из кэша — показать сразу, пока идёт запрос.
@injectable
class GetCachedBanners {
  const GetCachedBanners(this._repository);

  final HomeRepository _repository;

  Future<Result<Cached<List<PromoBanner>>?>> call() =>
      _repository.getCachedBanners();
}
