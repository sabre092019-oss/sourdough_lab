import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../presentation/theme/app_theme.dart';

class _AppThemeNotifier extends StateNotifier<AppTheme> {
  _AppThemeNotifier() : super(AppTheme());
}

final appThemeProvider = StateNotifierProvider<_AppThemeNotifier, AppTheme>(
  (ref) => _AppThemeNotifier(),
);
