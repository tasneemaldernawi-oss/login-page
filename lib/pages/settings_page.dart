import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:statless/widgets/language_button.dart';
import 'package:statless/services/auth_service.dart';
import 'package:provider/provider.dart';
import 'package:statless/providers/theme_provider.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(title: Text(context.tr('settings.title'))),
      body: ListView(
        children: [
          //ready-made row
          ListTile(
            leading: Icon(Icons.dark_mode),
            title: Text(context.tr('settings.dark_mode')),
            trailing: Switch(
              value: isDark,
              onChanged: (value) {
                context.read<ThemeProvider>().changeTheme(value);
              },
            ),
          ),
          //language button
          ListTile(
            title: Text(context.tr('settings.language')),
            trailing: const LanguageButton(),
          ),
          //logout button
          ListTile(
            title: Text(context.tr('settings.logout')),
            leading: const Icon(Icons.logout),
            onTap: () {
              AuthService().signOut();
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}
