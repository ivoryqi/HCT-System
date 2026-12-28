import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/format/hct_format.dart';
import '../../app/motion.dart';
import '../../app/strings.dart';
import '../../app/theme/tokens.dart';
import '../../data/demo.dart';
import '../../widgets/action_card.dart';
import '../../widgets/alert_preview_card.dart';
import '../../widgets/hct_card.dart';
import '../../widgets/section_header.dart';
import '../../widgets/stat_tile.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final now = DateTime(2026, 12, 27, 19, 30);

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        HctTokens.pagePadding,
        12,
        HctTokens.pagePadding,
        24,
      ),
      children: [
        HctAppear(
          order: 0,
          child: Text(
            S.greetingLine(HctFormat.dateLong(now), S.goodEvening),
            textAlign: TextAlign.start,
            style: TextStyle(fontSize: 12, color: colors.muted),
          ),
        ),
        const SizedBox(height: 6),
        HctAppear(
          order: 1,
          child: Text(
            S.homeHeadline(demoUser.name.split(' ').first, demoAlerts.length),
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: colors.text,
              height: 1.3,
            ),
          ),
        ),
        const SizedBox(height: 14),
        AlertPreviewCard(
          alerts: demoAlerts,
          shown: 3,
          onSeeAll: () => context.push('/audit'),
        ),
        const SizedBox(height: 12),
        HctAppear(
          order: 2,
          child: ActionCard(
            icon: Icons.add,
            title: S.newEntry,
            subtitle: S.newEntrySub,
            primary: true,
            onTap: () => context.push('/new'),
          ),
        ),
        const SizedBox(height: 10),
        HctAppear(
          order: 3,
          child: ActionCard(
            icon: Icons.fact_check_outlined,
            title: S.reviewRecords,
            subtitle: S.reviewRecordsSub,
            onTap: () => context.push('/audit'),
          ),
        ),
        const SizedBox(height: 14),
        HctAppear(
          order: 4,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // the tiles need their period, or a bare number says nothing
              Padding(
                padding: const EdgeInsets.only(bottom: 6, right: 2),
                child: Text(
                  S.statPeriod,
                  textAlign: TextAlign.start,
                  style: TextStyle(fontSize: 11, color: colors.muted),
                ),
              ),
              Row(
                children: [
                  for (var i = 0; i < demoStats.length; i++) ...[
                    if (i > 0) const SizedBox(width: 8),
                    StatTile(
                      value: demoStats[i].value,
                      label: demoStats[i].label,
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        HctAppear(
          order: 5,
          child: SectionHeader(
            title: S.sectionRecent,
            action: S.all,
            onAction: () {},
          ),
        ),
        HctCard(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
          child: Column(
            children: [
              for (var i = 0; i < demoActivities.length; i++) ...[
                if (i > 0) Divider(height: 1, color: colors.border),
                _ActivityRow(activity: demoActivities[i], order: 6 + i),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _ActivityRow extends StatelessWidget {
  const _ActivityRow({required this.activity, required this.order});

  final DemoActivity activity;
  final int order;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return HctAppear(
      order: order,
      step: HctMotion.rowStagger,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    activity.title,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: colors.text,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    activity.meta,
                    style: TextStyle(fontSize: 11, color: colors.muted),
                  ),
                ],
              ),
            ),
            if (activity.isNew)
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: colors.primaryTint,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  S.badgeNew,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: colors.primary,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
