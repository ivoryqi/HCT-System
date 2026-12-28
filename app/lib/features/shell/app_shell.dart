import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/motion.dart';
import '../../app/strings.dart';
import '../../data/demo.dart';
import '../../app/theme/tokens.dart';
import '../clients/clients_page.dart';
import '../home/home_page.dart';
import '../more/more_page.dart';
import '../workers/workers_page.dart';
import 'arch_tab_bar.dart';
import 'desktop_shell.dart';

class AppShell extends ConsumerStatefulWidget {
  const AppShell({super.key});

  @override
  ConsumerState<AppShell> createState() => _AppShellState();
}

class _AppShellState extends ConsumerState<AppShell> {
  int _index = 0;

  static const _pages = <Widget>[
    HomePage(),
    WorkersPage(),
    ClientsPage(),
    MorePage(),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final motion = context.motion;

    // one breakpoint decides the shell: a rail and a wide body above it,
    // the tab bar and the phone layout below it
    final wide = MediaQuery.sizeOf(context).width >= 900;
    if (wide) return const DesktopShell();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colors.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        toolbarHeight: 56,
        titleSpacing: 8,
        title: Row(
          children: [
            IconButton(
              onPressed: () {},
              icon: Icon(Icons.menu, color: colors.text),
              tooltip: S.tabMore,
            ),
            Text(
              S.appTitle,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: colors.text,
              ),
            ),
            const Spacer(),
            _NotificationBell(count: demoAlerts.length),
            const SizedBox(width: 4),
          ],
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: colors.border),
        ),
      ),
      body: AnimatedSwitcher(
        duration: motion.dissolve,
        reverseDuration: motion.dissolveOut,
        switchInCurve: HctMotion.dissolveCurve,
        switchOutCurve: HctMotion.dissolveCurve,
        // the outgoing screen stays mounted underneath, so the two
        // states cross into each other instead of one replacing one
        layoutBuilder: (current, previous) => Stack(
          children: [
            ...previous,
            ?current,
          ],
        ),
        child: KeyedSubtree(
          key: ValueKey<int>(_index),
          child: _pages[_index],
        ),
      ),
      bottomNavigationBar: ArchTabBar(
        index: _index,
        onChanged: (i) => setState(() => _index = i),
      ),
    );
  }
}

class _NotificationBell extends StatelessWidget {
  const _NotificationBell({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        IconButton(
          onPressed: () {},
          tooltip: S.notifications,
          icon: Icon(Icons.notifications_none, color: colors.muted),
        ),
        if (count > 0)
          Positioned(
            right: 6,
            top: 6,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
              decoration: BoxDecoration(
                color: colors.danger,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                '$count',
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.w700,
                  color: colors.onPrimary,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
