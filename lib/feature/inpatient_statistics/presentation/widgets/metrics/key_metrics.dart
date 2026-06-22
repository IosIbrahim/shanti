import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/resources/app_strings.dart';
import '../../../../../core/resources/language_manager.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/widgets/charts/dashboard_charts.dart';
import '../../../../../core/widgets/dashboard/metric_tile.dart';
import '../../../domain/entity/inpatient_models.dart';
import '../../bloc/inpatient_bloc.dart';
import '../../bloc/inpatient_state.dart';

// ─── Key Metrics Row ─────────────────────────────────────────────────────────

class KeyMetricsRow extends StatelessWidget {
  const KeyMetricsRow({super.key});

  @override
  Widget build(BuildContext context) {
    final isArabic = context.isArabic;

    return BlocSelector<InpatientBloc, InpatientState, CardState<List<KpiValue>>>(
      selector: (state) => state.kpis,
      builder: (context, kpisState) => CardStateView<List<KpiValue>>(
        state: kpisState,
        minHeight: 140,
        builder: (kpis) => IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: _tile(
                  kpi: _find(kpis, InpatientKpi.alos.code),
                  isArabic: isArabic,
                  icon: Icons.access_time_rounded,
                  title: AppStrings.alos.tr(),
                  subtitle: AppStrings.avgStayDays.tr(),
                  gradient: AppColors.metricBlueGradient,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _tile(
                  kpi: _find(kpis, InpatientKpi.bedTurnover.code),
                  isArabic: isArabic,
                  icon: Icons.sync_rounded,
                  title: AppStrings.bedTurnoverShort.tr(),
                  subtitle: AppStrings.bedTurnover.tr(),
                  gradient: AppColors.metricGreenGradient,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  KpiValue? _find(List<KpiValue> kpis, String code) {
    for (final kpi in kpis) {
      if (kpi.requestedCode == code) return kpi;
    }
    return null;
  }

  Widget _tile({
    required KpiValue? kpi,
    required bool isArabic,
    required IconData icon,
    required String title,
    required String subtitle,
    required Gradient gradient,
  }) {
    final value =
        kpi == null ? '—' : '${kpi.value(isArabic)}${kpi.suffix(isArabic)}';
    final trend = kpi == null
        ? ''
        : AppStrings.kpiVsPeriod.tr(args: [
            '${kpi.trendValue}${kpi.suffix(isArabic)}',
            kpi.prevPeriodDesc(isArabic),
          ]);
    return MetricTile(
      icon: icon,
      title: title,
      value: value,
      subtitle: subtitle,
      trend: trend,
      trendUp: kpi?.trendUp ?? true,
      gradient: gradient,
    );
  }
}
