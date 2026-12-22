import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_shell.dart';
import 'app_theme.dart';
import 'theme_mode_provider.dart';

class BennyBooApp extends ConsumerWidget {
  const BennyBooApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp(
      title: 'Benny Boo',
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: ref.watch(themeModeProvider),
      home: const AppShell(),
    );
  }
}
