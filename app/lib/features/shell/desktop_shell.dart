import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/motion.dart';
import '../../app/strings.dart';
import '../../app/theme/tokens.dart';
import '../../data/demo.dart';
import '../clients/clients_page.dart';
import '../home/home_page.dart';
import '../more/more_page.dart';
import '../workers/workers_page.dart';

/// The wide layout: a rail of destinations on the start side, a header
/// with the screen's name and the one action that is always useful, and
/// the screen itself in the space that is left.
class DesktopShell extends StatefulWidget {
  const DesktopShell({super.key});

  @override
  State<DesktopShell> createState() => _DesktopShellState();
}

class _DesktopShellState extends State<DesktopShell> {
  int _index = 0;

  static const _pages = <Widget>[
    HomePage(),
    WorkersPage(),
    ClientsPage(),
    MorePage(),
  ];

  static const _titles = <String>[
    S.navDashboard,
    S.tabWorkers,
    S.tabClients,
    S.tabMore,
  ];

  @override
  Widget build(BuildContext context) {
    final motion = context.motion;

    return Scaffold(
      body: Row(
        children: [
          _DesktopRail(
            index: _index,
            onChanged: (i) => setState(() => _index = i),
          ),
          Expanded(
            child: Column(
              children: [
                _DesktopHeader(title: _titles[_index]),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: motion.dissolve,
                    reverseDuration: motion.dissolveOut,
                    switchInCurve: HctMotion.dissolveCurve,
                    switchOutCurve: HctMotion.dissolveCurve,
                    layoutBuilder: (current, previous) => Stack(
                      children: [...previous, ?current],
                    ),
                    child: KeyedSubtree(
                      key: ValueKey<int>(_index),
                      child: _pages[_index],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DesktopRail extends StatelessWidget {
  const _DesktopRail({required this.index, required this.onChanged});

  final int index;
  final ValueChanged<int> onChanged;

  static const _items = <(IconData, String, int?)>[
    (Icons.dashboard_outlined, S.navDashboard, 0),
    (Icons.badge_outlined, S.tabWorkers, 1),
    (Icons.people_outline, S.tabClients, 2),
    // not built yet, and saying so is better than a dead tap
    (Icons.description_outlined, S.navContracts, null),
    (Icons.insights_outlined, S.navReports, null),
    (Icons.history, S.navAudit, null),
    (Icons.settings_outlined, S.navSettings, null),
    (Icons.more_horiz, S.tabMore, 3),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      width: 236,
      decoration: BoxDecoration(
        color: colors.surface,
        border: BorderDirectional(end: BorderSide(color: colors.border)),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 18, 16, 18),
              child: Row(
                children: [
                  // the brand mark, neutral: red means act, blue means press
                  Container(
                    width: 36,
                    height: 36,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: colors.raised,
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Text(
                      'HCT',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.4,
                        color: colors.text,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          S.appTitle,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: colors.text,
                          ),
                        ),
                        const SizedBox(height: 1),
                        Text(
                          S.brandSubtitle,
                          style: TextStyle(fontSize: 11, color: colors.muted),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Divider(height: 1, color: colors.border),
            const SizedBox(height: 8),
            for (var i = 0; i < _items.length; i++)
              _RailItem(
                icon: _items[i].$1,
                label: _items[i].$2,
                destination: _items[i].$3,
                selected: _items[i].$3 == index,
                onTap: _items[i].$3 == null
                    ? null
                    : () => onChanged(_items[i].$3!),
              ),
            const Spacer(),
            Divider(height: 1, color: colors.border),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 15,
                    backgroundColor: colors.primaryTint,
                    child: Text(
                      demoUser.name.characters.first,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: colors.primary,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          demoUser.name,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: colors.text,
                          ),
                        ),
                        Text(
                          demoUser.role,
                          style: TextStyle(fontSize: 11, color: colors.muted),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RailItem extends StatefulWidget {
  const _RailItem({
    required this.icon,
    required this.label,
    required this.destination,
    required this.selected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final int? destination;
  final bool selected;
  final VoidCallback? onTap;

  @override
  State<_RailItem> createState() => _RailItemState();
}

class _RailItemState extends State<_RailItem> {
  bool _hovered = false;
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final built = widget.onTap != null;
    final fg = widget.selected
        ? colors.primary
        : built
            ? colors.text
            : colors.muted;

    final background = widget.selected
        ? colors.primaryTint
        : (_hovered || _focused)
            ? colors.raised
            : colors.surface;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
      child: MouseRegion(
        cursor: built ? SystemMouseCursors.click : SystemMouseCursors.basic,
        onEnter: (_) => setState(() => _hovered = true),
        onExit: (_) => setState(() => _hovered = false),
        child: Focus(
          onFocusChange: (v) => setState(() => _focused = v),
          child: Semantics(
            selected: widget.selected,
            button: built,
            child: GestureDetector(
              onTap: widget.onTap,
              behavior: HitTestBehavior.opaque,
              child: AnimatedContainer(
                duration: HctMotion.hover,
                height: 40,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: background,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: _focused ? colors.primary : Colors.transparent,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(widget.icon, size: 18, color: fg),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        widget.label,
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: widget.selected
                              ? FontWeight.w600
                              : FontWeight.w500,
                          color: fg,
                        ),
                      ),
                    ),
                    if (!built)
                      Text(
                        S.soon,
                        style: TextStyle(fontSize: 10, color: colors.muted),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DesktopHeader extends StatelessWidget {
  const _DesktopHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border(bottom: BorderSide(color: colors.border)),
      ),
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 14),
      child: Row(
        children: [
          Text(
            S.home,
            style: TextStyle(fontSize: 12, color: colors.muted),
          ),
          Text(
            ' / ',
            style: TextStyle(fontSize: 12, color: colors.border),
          ),
          Text(
            title,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: colors.text,
            ),
          ),
          const Spacer(),
          OutlinedButton(
            onPressed: () => context.push('/new'),
            style: OutlinedButton.styleFrom(
              minimumSize: const Size(44, 40),
              side: BorderSide(color: colors.border),
              foregroundColor: colors.text,
              textStyle: TextStyle(
                fontFamily: 'IBM Plex Sans Arabic',
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: colors.text,
              ),
            ),
            child: const Text(S.entryTitle),
          ),
          const SizedBox(width: 8),
          FilledButton(
            onPressed: () => context.push('/payment'),
            style: FilledButton.styleFrom(
              minimumSize: const Size(44, 40),
              padding: const EdgeInsets.symmetric(horizontal: 16),
            ),
            child: const Text(S.paymentTitle),
          ),
          const SizedBox(width: 12),
          Stack(
            clipBehavior: Clip.none,
            children: [
              IconButton(
                onPressed: () {},
                tooltip: S.notifications,
                icon: Icon(Icons.notifications_none, color: colors.muted),
              ),
              if (demoAlerts.isNotEmpty)
                Positioned(
                  right: 6,
                  top: 6,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                    decoration: BoxDecoration(
                      color: colors.danger,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      '${demoAlerts.length}',
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                        color: colors.onPrimary,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
