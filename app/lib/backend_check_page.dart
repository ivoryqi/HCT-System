import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/session.dart';
import 'app/strings.dart';
import 'app/theme/theme_mode.dart';
import 'features/audit/data/audit_repository.dart';
import 'features/audit/domain/audit_event.dart';
import 'features/auth/data/auth_repository.dart';
import 'features/settings/data/settings_repository.dart';
import 'features/settings/domain/app_settings.dart';
import 'features/users/data/users_repository.dart';
import 'features/users/domain/app_user.dart';

final authRepositoryProvider =
    Provider((ref) => AuthRepository(ref.watch(supabaseProvider)));
final usersRepositoryProvider =
    Provider((ref) => UsersRepository(ref.watch(supabaseProvider)));
final settingsRepositoryProvider =
    Provider((ref) => SettingsRepository(ref.watch(supabaseProvider)));
final auditRepositoryProvider =
    Provider((ref) => AuditRepository(ref.watch(supabaseProvider)));

/// A temporary screen whose only job is to prove the data layer works
/// against a real project before any screen is built on it. Delete it
/// when the shell lands.
class BackendCheckPage extends ConsumerStatefulWidget {
  const BackendCheckPage({super.key});

  @override
  ConsumerState<BackendCheckPage> createState() => _BackendCheckPageState();
}

class _BackendCheckPageState extends ConsumerState<BackendCheckPage> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _lines = <String>[];
  bool _busy = false;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _say(String line) => setState(() => _lines.insert(0, line));

  Future<void> _run(Future<void> Function() body) async {
    setState(() => _busy = true);
    try {
      await body();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final session = ref.watch(sessionProvider);
    final current = session.asData?.value;

    return Scaffold(
      appBar: AppBar(
        title: const Text(S.appTitle),
        actions: [
          IconButton(
            tooltip: S.appearance,
            onPressed: () {
              final next = ref.read(themeModeProvider) == ThemeMode.dark
                  ? ThemeMode.light
                  : ThemeMode.dark;
              ref.read(themeModeProvider.notifier).set(next);
            },
            icon: const Icon(Icons.brightness_6),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              if (current == null)
                _signInForm()
              else
                _signedIn(current),
              const SizedBox(height: 24),
              ..._lines.map((line) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Text(line),
                  )),
            ],
          ),
        ),
      ),
    );
  }

  Widget _signInForm() => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: _email,
            decoration: const InputDecoration(labelText: S.email),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _password,
            obscureText: true,
            decoration: const InputDecoration(labelText: S.password),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _busy
                ? null
                : () => _run(() async {
                      final failure =
                          await ref.read(authRepositoryProvider).signIn(
                                email: _email.text,
                                password: _password.text,
                              );
                      _say(failure?.message ?? S.signedIn);
                    }),
            child: const Text(S.signIn),
          ),
        ],
      );

  Widget _signedIn(Session session) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('${session.fullName} · ${session.role?.label ?? S.noRole}'),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              OutlinedButton(
                onPressed: _busy ? null : () => _run(_checkUsers),
                child: const Text(S.accounts),
              ),
              OutlinedButton(
                onPressed: _busy ? null : () => _run(_checkSettings),
                child: const Text(S.settingsTitle),
              ),
              OutlinedButton(
                onPressed: _busy ? null : () => _run(_checkAudit),
                child: const Text(S.auditTitle),
              ),
              OutlinedButton(
                onPressed: _busy
                    ? null
                    : () => _run(() async {
                          await ref.read(authRepositoryProvider).signOut();
                          _say(S.signedOut);
                        }),
                child: const Text(S.signOut),
              ),
            ],
          ),
        ],
      );

  Future<void> _checkUsers() async {
    final result = await ref.read(usersRepositoryProvider).list();
    final users = result.valueOrNull;
    if (users == null) {
      _say(result.failureOrNull?.message ?? S.unknown);
      return;
    }
    _say(S.count('${users.length}', S.unitAccount));
    for (final AppUser user in users) {
      _say('· ${user.fullName} — ${user.role?.label ?? S.noRole}'
          '${user.isActive ? '' : ' — ${S.suspended}'}');
    }
  }

  Future<void> _checkSettings() async {
    final result = await ref.read(settingsRepositoryProvider).read();
    final AppSettings? settings = result.valueOrNull;
    if (settings == null) {
      _say(result.failureOrNull?.message ?? S.unknown);
      return;
    }
    _say(S.settingsLine(settings.swapLimit, settings.warrantyAlertDays,
        settings.documentAlertDays));
  }

  Future<void> _checkAudit() async {
    final result = await ref.read(auditRepositoryProvider).page(
          filter: const AuditFilter(),
          limit: 10,
        );
    final page = result.valueOrNull;
    if (page == null) {
      _say(result.failureOrNull?.message ?? S.unknown);
      return;
    }
    if (page.total == 0) {
      _say(S.auditEmpty);
      return;
    }
    _say(S.count('${page.total}', S.unitChange));
    for (final event in page.rows) {
      _say('· ${event.action} ${event.entityTable} '
          '${event.reason == null ? '' : '— ${event.reason}'}');
    }
  }
}
