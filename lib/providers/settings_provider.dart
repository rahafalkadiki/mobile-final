import 'package:material_ui/material_ui.dart';
import 'package:easy_localization/easy_localization.dart';

class SettingsProvider extends ChangeNotifier {
  ThemeMode themeMode = ThemeMode.light;

  bool get isDark => themeMode == ThemeMode.dark;

  void toggleDark(bool value) {
    themeMode = value ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  Future<void> setLanguage(BuildContext context, String code) async {
    await context.setLocale(Locale(code)); // easy_localization saves it
    notifyListeners();
  }
}
