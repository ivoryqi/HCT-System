import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/strings.dart';
import '../../app/theme/theme_mode.dart';
import '../auth/signed_in.dart';
import '../../app/theme/tokens.dart';
import '../../data/demo.dart';
import '../../widgets/hct_card.dart';
import '../../widgets/icon_tile.dart';

class MorePage extends ConsumerWidget {
  const MorePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.colors;
    final mode = ref.watch(themeModeProvider);

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        HctTokens.pagePadding,
        16,
        HctTokens.pagePadding,
        24,
      ),
      children: [
        HctCard(
          child: Row(
            children: [
              IconTile(icon: Icons.person, color: colors.info),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      demoUser.name,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: colors.text,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      demoUser.phone,
                      style: TextStyle(fontSize: 12, color: colors.muted),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      demoUser.role,
                      style: TextStyle(fontSize: 12, color: colors.muted),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        HctCard(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
          child: Column(
            children: [
              _MoreRow(
                icon: Icons.brightness_6_outlined,
                label: S.appearance,
                value: switch (mode) {
                  ThemeMode.light => S.themeLight,
                  ThemeMode.dark => S.themeDark,
                  ThemeMode.system => S.themeSystem,
                },
                onTap: () => _pickTheme(context, ref),
              ),
              Divider(height: 1, color: colors.border),
              _MoreRow(
                icon: Icons.logout,
                label: S.signOut,
                onTap: () =>
                    ref.read(signedInProvider.notifier).signOut(),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _pickTheme(BuildContext context, WidgetRef ref) async {
    final current = ref.read(themeModeProvider);

    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: context.colors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(HctTokens.radiusCard),
        ),
      ),
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final option in ThemeMode.values)
              ListTile(
                title: Text(
                  switch (option) {
                    ThemeMode.light => S.themeLight,
                    ThemeMode.dark => S.themeDark,
                    ThemeMode.system => S.themeSystem,
                  },
                  style: const TextStyle(fontSize: 14),
                ),
                trailing: option == current
                    ? Icon(Icons.check, size: 20, color: context.colors.primary)
                    : null,
                onTap: () {
                  ref.read(themeModeProvider.notifier).set(option);
                  Navigator.of(sheetContext).pop();
                },
              ),
          ],
        ),
      ),
    );
  }
}

class _MoreRow extends StatelessWidget {
  const _MoreRow({
    required this.icon,
    required this.label,
    this.value,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String? value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(HctTokens.radius),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        child: Row(
          children: [
            Icon(icon, size: 20, color: colors.muted),
            const SizedBox(width: 12),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: colors.text,
              ),
            ),
            const Spacer(),
            if (value != null)
              Text(
                value!,
                style: TextStyle(fontSize: 12, color: colors.muted),
              ),
            const SizedBox(width: 4),
            Icon(Icons.chevron_left, size: 18, color: colors.muted),
          ],
        ),
      ),
    );
  }
}
