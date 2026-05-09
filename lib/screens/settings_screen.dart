import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../main.dart';
import 'login_screen.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final appState = MyApp.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text(
              'Dark mode',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
            subtitle: Text(
              appState.isDarkMode
                  ? 'Switch to a brighter professional look'
                  : 'Switch to a darker professional look',
            ),
            value: appState.isDarkMode,
            onChanged: (_) => appState.toggleThemeMode(),
            secondary: Icon(
              appState.isDarkMode
                  ? Icons.dark_mode_rounded
                  : Icons.light_mode_rounded,
            ),
          ),
          const Divider(height: 1),
          ListTile(
            title: Text(t.english),
            onTap: () => MyApp.of(context).changeLanguage(const Locale('en')),
          ),
          ListTile(
            title: Text(t.marathi),
            onTap: () => MyApp.of(context).changeLanguage(const Locale('mr')),
          ),
          ListTile(
            title: Text(t.hindi),
            onTap: () => MyApp.of(context).changeLanguage(const Locale('hi')),
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.logout_rounded),
            title: const Text('Logout'),
            onTap: () async {
              await FirebaseAuth.instance.signOut();
              if (!context.mounted) return;
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (route) => false,
              );
            },
          ),
        ],
      ),
    );
  }
}
