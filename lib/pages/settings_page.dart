import 'package:material_ui/material_ui.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/settings_provider.dart';
import 'login_page.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      appBar: AppBar(title: Text(context.tr('settings'))),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.person),
            title: Text(auth.user?.displayName ?? ''),
            subtitle: Text(auth.user?.email ?? ''),
          ),
          SwitchListTile(
            secondary: const Icon(Icons.dark_mode),
            title: Text(context.tr('dark_mode')),
            value: settings.isDark,
            onChanged: settings.toggleDark,
          ),
          ListTile(
            leading: const Icon(Icons.language),
            title: Text(context.tr('language')),
            trailing: SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'en', label: Text('EN')),
                ButtonSegment(value: 'ar', label: Text('ع')),
              ],
              selected: {context.locale.languageCode},
              onSelectionChanged: (value) => settings.setLanguage(context, value.first),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.logout),
            title: Text(context.tr('logout')),
            onTap: () async {
              final navigator = Navigator.of(context);
              await auth.logout();
              navigator.pushAndRemoveUntil(
                  MaterialPageRoute(builder: (_) => const LoginPage()), (_) => false);
            },
          ),
        ],
      ),
    );
  }
}
