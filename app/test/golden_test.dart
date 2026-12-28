import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hct/app/theme/theme_mode.dart';
import 'package:hct/features/auth/signed_in.dart';
import 'package:hct/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Renders the app at phone size with the real font, so the layout can
/// be looked at without a device. Run with:
///   flutter test --update-goldens
/// The goldens render the app past its sign-in gate, except the one that
/// renders the gate itself.
class _SignedIn extends SignedInController {
  @override
  bool build() => true;
}

Future<void> _loadIcons() async {
  final file = File(
    '/tmp/fl/flutter/bin/cache/artifacts/material_fonts/'
    'MaterialIcons-Regular.otf',
  );
  if (!file.existsSync()) return;
  final loader = FontLoader('MaterialIcons')
    ..addFont(Future<ByteData>.value(
      ByteData.sublistView(file.readAsBytesSync()),
    ));
  await loader.load();
}

Future<void> _loadFonts() async {
  final loader = FontLoader('IBM Plex Sans Arabic');
  for (final weight in ['Regular', 'Medium', 'SemiBold', 'Bold']) {
    final bytes = File('assets/fonts/IBMPlexSansArabic-$weight.ttf')
        .readAsBytesSync();
    loader.addFont(Future<ByteData>.value(ByteData.sublistView(bytes)));
  }
  await loader.load();
}

Future<void> _pump(
  WidgetTester tester, {
  required ThemeMode mode,
  required String tab,
}) async {
  SharedPreferences.setMockInitialValues({});
  tester.view.physicalSize = const Size(390 * 2, 844 * 2);
  tester.view.devicePixelRatio = 2;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        deviceThemeModeProvider.overrideWithValue(mode),
        signedInProvider.overrideWith(_SignedIn.new),
      ],
      child: const HctApp(),
    ),
  );
  await tester.pumpAndSettle();

  if (tab != 'home') {
    await tester.tap(find.text(tab));
    await tester.pumpAndSettle();
  }
}

Future<void> _pumpDesktop(
  WidgetTester tester, {
  required ThemeMode mode,
  String? tab,
}) async {
  SharedPreferences.setMockInitialValues({});
  tester.view.physicalSize = const Size(1440, 900);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        deviceThemeModeProvider.overrideWithValue(mode),
        signedInProvider.overrideWith(_SignedIn.new),
      ],
      child: const HctApp(),
    ),
  );
  await tester.pumpAndSettle();

  if (tab != null) {
    await tester.tap(find.text(tab));
    await tester.pumpAndSettle();
  }
}

void main() {
  setUpAll(() async {
    await _loadFonts();
    await _loadIcons();
  });

  testWidgets('home, light', (tester) async {
    await _pump(tester, mode: ThemeMode.light, tab: 'home');
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/home_light.png'),
    );
  });

  testWidgets('sign in, light', (tester) async {
    SharedPreferences.setMockInitialValues({});
    tester.view.physicalSize = const Size(390 * 2, 844 * 2);
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          deviceThemeModeProvider.overrideWithValue(ThemeMode.light),
        ],
        child: const HctApp(),
      ),
    );
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/sign_in_light.png'),
    );
  });

  testWidgets('desktop home, light', (tester) async {
    await _pumpDesktop(tester, mode: ThemeMode.light);
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/desktop_home_light.png'),
    );
  });

  testWidgets('desktop workers table, light', (tester) async {
    await _pumpDesktop(tester, mode: ThemeMode.light, tab: 'العمال');
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/desktop_workers_light.png'),
    );
  });

  testWidgets('desktop clients table, light', (tester) async {
    await _pumpDesktop(tester, mode: ThemeMode.light, tab: 'العملاء');
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/desktop_clients_light.png'),
    );
  });

  testWidgets('desktop audit table, light', (tester) async {
    await _pumpDesktop(tester, mode: ThemeMode.light);
    await tester.tap(find.text('مراجعة السجلات'));
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/desktop_audit_light.png'),
    );
  });

  testWidgets('alerts, light', (tester) async {
    await _pump(tester, mode: ThemeMode.light, tab: 'home');
    await tester.tap(find.textContaining('شوف'));
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/alerts_light.png'),
    );
  });

  testWidgets('alerts resolved tab, light', (tester) async {
    await _pump(tester, mode: ThemeMode.light, tab: 'home');
    await tester.tap(find.textContaining('شوف'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('اتظبطت'));
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/alerts_resolved_light.png'),
    );
  });

  testWidgets('workers, light', (tester) async {
    await _pump(tester, mode: ThemeMode.light, tab: 'العمال');
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/workers_light.png'),
    );
  });

  testWidgets('worker record, light', (tester) async {
    await _pump(tester, mode: ThemeMode.light, tab: 'العمال');
    await tester.tap(find.byType(InkWell).at(3));
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/worker_record_light.png'),
    );
  });

  testWidgets('more, light', (tester) async {
    await _pump(tester, mode: ThemeMode.light, tab: 'المزيد');
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/more_light.png'),
    );
  });

  testWidgets('audit, light', (tester) async {
    await _pump(tester, mode: ThemeMode.light, tab: 'home');
    await tester.tap(find.text('مراجعة السجلات'));
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/audit_light.png'),
    );
  });

  testWidgets('entry hub, light', (tester) async {
    await _pump(tester, mode: ThemeMode.light, tab: 'home');
    await tester.tap(find.text('إدخال جديد'));
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/entry_hub_light.png'),
    );
  });

  testWidgets('new client form, light', (tester) async {
    await _pump(tester, mode: ThemeMode.light, tab: 'home');
    await tester.tap(find.text('إدخال جديد').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('عميل جديد'));
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/new_client_light.png'),
    );
  });

  testWidgets('payment form, light', (tester) async {
    await _pump(tester, mode: ThemeMode.light, tab: 'home');
    await tester.tap(find.text('إدخال جديد'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('دفعة'));
    await tester.pumpAndSettle();
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/payment_light.png'),
    );
  });

  testWidgets('home, dark', (tester) async {
    await _pump(tester, mode: ThemeMode.dark, tab: 'home');
    await expectLater(
      find.byType(MaterialApp),
      matchesGoldenFile('goldens/home_dark.png'),
    );
  });
}
