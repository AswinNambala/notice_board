import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'theme_mode_provider.g.dart';

@Riverpod(keepAlive: true)
class ThemeModeController extends _$ThemeModeController {
  @override
  ThemeMode build() => ThemeMode.system;

  void toggle(Brightness currentBrightness) {
    state = currentBrightness == Brightness.dark ? ThemeMode.light : ThemeMode.dark;
  }
}
