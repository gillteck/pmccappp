import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/pmcc_theme.dart';
import 'features/navigation/main_shell.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    const ProviderScope(
      child: PMCCApp(),
    ),
  );
}

class PMCCApp extends ConsumerWidget {
  const PMCCApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);

    return MaterialApp(
      title: 'PMCC 4th Watch',
      debugShowCheckedModeBanner: false,
      theme: PMCCTheme.lightTheme,
      darkTheme: PMCCTheme.darkTheme,
      themeMode: themeMode,
      home: const MainShellScreen(),
    );
  }
}
