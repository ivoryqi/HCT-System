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

    final stats = demoStatsFor(now);
    final wide = MediaQuery.sizeOf(context).width >= 900;

    final alertsCard = AlertPreviewCard(
      alerts: demoAlerts,
      shown: wide ? demoAlerts.length : 3,
      onSeeAll: () => context.push('/alerts'),
    );

    final actions = Column(
      children: [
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
      ],
    );

    final figures = HctAppear(
      order: 4,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 6, right: 2),
            child: Text(
              S.statPeriod(HctFormat.monthName(now)),
              textAlign: TextAlign.start,
              style: TextStyle(fontSize: 11, color: colors.muted),
            ),
          ),
          if (wide)
            Column(
              children: [
                for (var row = 0; row < 2; row++) ...[
                  if (row > 0) const SizedBox(height: 8),
                  Row(
                    children: [
                      for (var col = 0; col < 2; col++) ...[
                        if (col > 0) const SizedBox(width: 8),
                        if (row * 2 + col < stats.length)
                          StatTile(
                            value: stats[row * 2 + col].value,
                            label: stats[row * 2 + col].label,
                          )
                        else
                          // keeps a lone third tile the same width as the
                          // pair above it instead of stretching it
                          const Spacer(),
                      ],
                    ],
                  ),
                ],
              ],
            )
          else
            Row(
              children: [
                for (final (i, stat) in stats.indexed) ...[
                  if (i > 0) const SizedBox(width: 8),
                  StatTile(value: stat.value, label: stat.label),
                ],
              ],
            ),
        ],
      ),
    );

    return ListView(
      padding: EdgeInsets.fromLTRB(
        wide ? 24 : HctTokens.pagePadding,
        wide ? 20 : 12,
        wide ? 24 : HctTokens.pagePadding,
        wide ? 28 : 24,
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
              fontSize: wide ? 26 : 22,
              fontWeight: FontWeight.w700,
              color: colors.text,
              height: 1.3,
            ),
          ),
        ),
        SizedBox(height: wide ? 18 : 14),
        if (wide)
          // alerts take the wide column, the figures shrink beside them
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(flex: 5, child: alertsCard),
              const SizedBox(width: 16),
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [actions, const SizedBox(height: 14), figures],
                ),
              ),
            ],
          )
        else ...[
          alertsCard,
          const SizedBox(height: 12),
          actions,
          const SizedBox(height: 14),
          figures,
        ],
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
