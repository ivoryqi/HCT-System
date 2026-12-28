import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/motion.dart';
import '../../app/strings.dart';
import '../../app/theme/tokens.dart';
import '../../widgets/icon_tile.dart';

class _Entry {
  const _Entry({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.route,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String? route;
}

const _entries = <_Entry>[
  _Entry(
    icon: Icons.person_add_alt_1,
    title: S.entryClient,
    subtitle: S.entryClientSub,
    route: '/client/new',
  ),
  _Entry(
    icon: Icons.badge_outlined,
    title: S.entryWorker,
    subtitle: S.entryWorkerSub,
    route: '/worker/new',
  ),
  _Entry(
    icon: Icons.assignment_turned_in_outlined,
    title: S.entryAssign,
    subtitle: S.entryAssignSub,
    route: '/assign',
  ),
  _Entry(
    icon: Icons.swap_horiz,
    title: S.entrySwap,
    subtitle: S.entrySwapSub,
    route: '/swap',
  ),
  _Entry(
    icon: Icons.receipt_long,
    title: S.entryPayment,
    subtitle: S.entryPaymentSub,
    route: '/payment',
  ),
];

class EntryHubPage extends StatelessWidget {
  const EntryHubPage({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: colors.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: Text(
          S.entryTitle,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: colors.text,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(height: 1, color: colors.border),
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(HctTokens.pagePadding),
        itemCount: _entries.length,
        separatorBuilder: (_, _) => const SizedBox(height: 10),
        itemBuilder: (context, i) {
          final entry = _entries[i];
          final enabled = entry.route != null;

          return HctAppear(
            order: i,
            step: HctMotion.rowStagger,
            child: Opacity(
              opacity: enabled ? 1 : 0.55,
              child: Material(
                color: colors.surface,
                borderRadius: BorderRadius.circular(HctTokens.radiusCard),
                child: InkWell(
                  borderRadius:
                      BorderRadius.circular(HctTokens.radiusCard),
                  onTap: enabled ? () => context.push(entry.route!) : null,
                  child: Ink(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      borderRadius:
                          BorderRadius.circular(HctTokens.radiusCard),
                      border: Border.all(color: colors.border),
                    ),
                    child: Row(
                      children: [
                        IconTile(icon: entry.icon),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                entry.title,
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: colors.text,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                entry.subtitle,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: colors.muted,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (!enabled)
                          Text(
                            S.comingSoon,
                            style: TextStyle(
                              fontSize: 11,
                              color: colors.muted,
                            ),
                          )
                        else
                          Icon(
                            Icons.chevron_left,
                            size: 20,
                            color: colors.muted,
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
