import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'theme_repository.dart';

const _key = 'hct.theme_mode';

/// The value read from the device before the first frame.
final deviceThemeModeProvider =
    Provider<ThemeMode>((ref) => ThemeMode.system);

final themeModeProvider =
    NotifierProvider<ThemeModeController, ThemeMode>(
  ThemeModeController.new,
);

class ThemeModeController extends Notifier<ThemeMode> {
  @override
  ThemeMode build() => ref.watch(deviceThemeModeProvider);

  /// The device copy first, so a cold start is right with no network;
  /// then the account row, so another machine inherits it.
  Future<void> set(ThemeMode mode) async {
    state = mode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, mode.name);
    await ref.read(themeRepositoryProvider).save(mode.name);
  }

  /// After sign-in the account wins and the device copy follows.
  Future<void> adopt(String? fromAccount) async {
    final mode = _parse(fromAccount) ?? state;
    state = mode;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, mode.name);
  }
}

ThemeMode? _parse(String? name) {
  for (final mode in ThemeMode.values) {
    if (mode.name == name) return mode;
  }
  return null;
}

Future<ThemeMode> readStoredThemeMode() async {
  final prefs = await SharedPreferences.getInstance();
  return _parse(prefs.getString(_key)) ?? ThemeMode.system;
}
