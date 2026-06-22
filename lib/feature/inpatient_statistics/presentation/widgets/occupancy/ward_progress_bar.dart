import 'package:flutter/material.dart';

import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/widgets/charts/dashboard_charts.dart';
import '../../../domain/entity/inpatient_models.dart';

// ─── Shared occupancy helpers ────────────────────────────────────────────────

/// Colour a progress bar by occupancy ratio: green < 70% ≤ orange < 90% ≤ red.
Color occupancyBarColor(WardOccupancy unit) {
  if (unit.total == 0) return AppColors.lightSlate;
  final ratio = unit.bedFull / unit.total;
  if (ratio >= 0.9) return AppColors.dangerRed;
  if (ratio >= 0.7) return AppColors.amber;
  return AppColors.green;
}

/// A [CardStateView] that renders a [WardProgressBar] for every unit in the
/// list. Shared between the wards and ICU occupancy cards; callers supply the
/// [icon] and [iconColor] to distinguish the two groups visually.
class UnitListFooter extends StatelessWidget {
  final CardState<List<WardOccupancy>> state;
  final bool isArabic;
  final IconData icon;
  final Color iconColor;

  const UnitListFooter({
    super.key,
    required this.state,
    required this.isArabic,
    required this.icon,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return CardStateView<List<WardOccupancy>>(
      state: state,
      minHeight: 80,
      builder: (units) => Column(
        children: [
          for (var i = 0; i < units.length; i++) ...[
            if (i > 0) const SizedBox(height: 10),
            WardProgressBar(
              icon: icon,
              iconColor: iconColor,
              label: units[i].name(isArabic),
              current: units[i].bedFull,
              total: units[i].total,
              barColor: occupancyBarColor(units[i]),
            ),
          ],
        ],
      ),
    );
  }
}

// ─── Ward Progress Bar ───────────────────────────────────────────────────────

class WardProgressBar extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String label;
  final int current;
  final int total;
  final Color barColor;

  const WardProgressBar({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.label,
    required this.current,
    required this.total,
    required this.barColor,
  });

  @override
  Widget build(BuildContext context) {
    // Guard total == 0: int 0/0 is NaN, which LinearProgressIndicator rejects.
    final ratio = total <= 0 ? 0.0 : (current / total).clamp(0.0, 1.0);

    return Row(
      children: [
        Icon(icon, size: 16, color: iconColor),
        const SizedBox(width: 8),
        SizedBox(
          width: 90,
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 12.5,
              color: AppColors.textDark,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(3),
            child: LinearProgressIndicator(
              value: ratio,
              minHeight: 6,
              backgroundColor: AppColors.lightSlate,
              valueColor: AlwaysStoppedAnimation<Color>(barColor),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          '$current/$total',
          style: const TextStyle(
            fontSize: 11.5,
            color: AppColors.textMid,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
