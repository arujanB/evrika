import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../entities/app_language.dart';
import '../repositories/settings_repository.dart';

/// Сохранить выбранный язык.
@injectable
class SaveLanguage {
  const SaveLanguage(this._repository);

  final SettingsRepository _repository;

  Future<Result<void>> call(AppLanguage language) =>
      _repository.saveLanguage(language);
}
