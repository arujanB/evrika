import 'package:injectable/injectable.dart';

import '../../../../core/error/result.dart';
import '../entities/app_theme_mode.dart';
import '../repositories/settings_repository.dart';

/// Сохранить выбранный режим темы.
@injectable
class SaveThemeMode {
  const SaveThemeMode(this._repository);

  final SettingsRepository _repository;

  Future<Result<void>> call(AppThemeMode mode) =>
      _repository.saveThemeMode(mode);
}
