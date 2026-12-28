import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/strings.dart';
import 'app/theme/theme.dart';
import 'app/theme/theme_mode.dart';
import 'app/router.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final storedMode = await readStoredThemeMode();

  runApp(
    ProviderScope(
      overrides: [deviceThemeModeProvider.overrideWithValue(storedMode)],
      child: const HctApp(),
    ),
  );
}

class HctApp extends ConsumerWidget {
  const HctApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return MaterialApp.router(
      title: S.appTitle,
      debugShowCheckedModeBanner: false,
      locale: const Locale('ar', 'EG'),
      supportedLocales: const [Locale('ar', 'EG')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: HctTheme.light(),
      darkTheme: HctTheme.dark(),
      themeMode: ref.watch(themeModeProvider),
      builder: (context, child) => Directionality(
        textDirection: TextDirection.rtl,
        child: child!,
      ),
      routerConfig: ref.watch(routerProvider),
    );
  }
}
