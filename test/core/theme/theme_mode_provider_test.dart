import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_board/core/theme/theme_mode_provider.dart';

void main() {
  group('ThemeModeController', () {
    test('defaults to ThemeMode.system and toggles between light and dark', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      expect(container.read(themeModeControllerProvider), ThemeMode.system);

      container.read(themeModeControllerProvider.notifier).toggle(Brightness.light);
      expect(container.read(themeModeControllerProvider), ThemeMode.dark);

      container.read(themeModeControllerProvider.notifier).toggle(Brightness.dark);
      expect(container.read(themeModeControllerProvider), ThemeMode.light);
    });
  });
}
