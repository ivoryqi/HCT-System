import 'package:flutter/material.dart';

import '../../app/motion.dart';
import '../../app/strings.dart';
import '../../app/theme/tokens.dart';
import 'arch_dome.dart';

class TabSpec {
  const TabSpec(this.icon, this.activeIcon, this.label);
  final IconData icon;
  final IconData activeIcon;
  final String label;
}

const tabs = <TabSpec>[
  TabSpec(Icons.home_outlined, Icons.home_rounded, S.tabHome),
  TabSpec(Icons.person_outline, Icons.person, S.tabWorkers),
  TabSpec(Icons.people_outline, Icons.people, S.tabClients),
  TabSpec(Icons.menu, Icons.menu, S.tabMore),
];

/// Each tab carries its own dome, so the one leaving fades where it
/// stands instead of sliding across the bar.
class ArchTabBar extends StatelessWidget {
  const ArchTabBar({
    super.key,
    required this.index,
    required this.onChanged,
  });

  final int index;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final motion = context.motion;

    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border(top: BorderSide(color: colors.border)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 72,
          child: Row(
            children: [
              for (var i = 0; i < tabs.length; i++)
                Expanded(
                  child: _TabItem(
                    spec: tabs[i],
                    active: i == index,
                    motion: motion,
                    onTap: () => onChanged(i),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  const _TabItem({
    required this.spec,
    required this.active,
    required this.motion,
    required this.onTap,
  });

  final TabSpec spec;
  final bool active;
  final HctMotionSet motion;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return InkWell(
      onTap: onTap,
      // a 44px target even on a short bar
      child: ConstrainedBox(constraints: const BoxConstraints(minHeight: 44),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          SizedBox(
            height: 44,
            child: Center(
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  AnimatedOpacity(
                    opacity: active ? 1 : 0,
                    duration: motion.dissolve,
                    curve: HctMotion.dissolveCurve,
                    child: Transform.translate(
                      offset: const Offset(0, -8),
                      child: ArchDome(
                        child: Icon(
                          spec.activeIcon,
                          size: 22,
                          color: colors.primary,
                        ),
                      ),
                    ),
                  ),
                  if (!active)
                    Icon(spec.icon, size: 24, color: colors.muted),
                ],
              ),
            ),
          ),
          const SizedBox(height: 2),
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Text(
              spec.label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: active ? FontWeight.w600 : FontWeight.w500,
                color: active ? colors.primary : colors.muted,
              ),
            ),
          ),
        ],
      ),
      ),
    );
  }
}
