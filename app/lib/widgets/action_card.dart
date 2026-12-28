import 'package:flutter/material.dart';

import '../app/theme/tokens.dart';
import 'icon_tile.dart';

/// A row-shaped card that leads somewhere: tinted icon, a title, one
/// line of explanation, and a chevron on the trailing edge.
class ActionCard extends StatelessWidget {
  const ActionCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.primary = false,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final foreground = primary ? colors.onPrimary : colors.text;
    final secondary =
        primary ? colors.onPrimary.withValues(alpha: 0.78) : colors.muted;

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(HctTokens.radiusCard),
      child: InkWell(
        borderRadius: BorderRadius.circular(HctTokens.radiusCard),
        onTap: onTap,
        child: Ink(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: primary ? colors.primary : colors.surface,
            borderRadius: BorderRadius.circular(HctTokens.radiusCard),
            border: Border.all(
              color: primary ? colors.primaryHover : colors.border,
            ),
          ),
          child: Row(
            children: [
              IconTile(
                icon: icon,
                color: primary ? colors.primary : colors.primary,
                background: primary ? colors.onPrimary : null,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: foreground,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 12,
                        color: secondary,
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_left,
                size: 20,
                color: secondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
