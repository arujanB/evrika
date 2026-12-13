import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../../../../core/storage/cached.dart';
import '../entities/promo_banner.dart';
import '../repositories/home_repository.dart';

/// Свежие баннеры с сервера.
@injectable
class FetchBanners {
  const FetchBanners(this._repository);

  final HomeRepository _repository;

  Future<Result<Cached<List<PromoBanner>>>> call() =>
      _repository.fetchBanners();
}
