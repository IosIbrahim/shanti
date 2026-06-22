import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/di.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/charts/dashboard_charts.dart';
import '../../../../core/widgets/charts/donut_chart/donut_chart.dart';
import '../../../../core/widgets/dashboard/dashboard.dart';
import '../../../filter/presentation/widgets/filter_sheet.dart';
import '../cubit/outpatient_cubit.dart';
import '../cubit/outpatient_state.dart';

/// Outpatient Analytics dashboard.
///
/// Built on the shared [DashboardScaffold] — this screen only supplies its
/// title, summary cards and section content. Charts come from
/// `core/widgets/charts`.
class OutpatientScreen extends StatelessWidget {
  const OutpatientScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<OutpatientCubit>(
      create: (_) => instance<OutpatientCubit>()..load(),
      child: BlocBuilder<OutpatientCubit, OutpatientState>(
        builder: (context, state) {
          return DashboardScaffold(
            title: 'Outpatient Analytics',
            subtitle: 'Real-time Clinic Monitoring',
            onFilter: () => openDashboardFilter(
              context,
              () => context.read<OutpatientCubit>().load(),
            ),
            cards: [
              SummaryCardData(
                iconAsset: DashIcons.users,
                value: '${state.totalToday}',
                label: 'Total Today',
                color: AppColors.blue,
                valueColor: AppColors.blue,
              ),
              SummaryCardData(
                iconAsset: DashIcons.cash,
                value: '${state.cashCount}',
                label: 'CASH',
                color: AppColors.green,
                valueColor: AppColors.green,
              ),
              SummaryCardData(
                iconAsset: DashIcons.creditCard,
                value: '${state.creditCount}',
                label: 'Credit',
                color: AppColors.purple,
                valueColor: AppColors.purple,
              ),
            ],
            children: [
              // ── Consultation Types ──────────────────────────────────────
              const SectionHeader(
                iconAsset: DashIcons.pie,
                title: 'Consultation Types',
              ),
              const SizedBox(height: 12),
              DonutChartCard(
                title: 'Cash vs Credit',
                state: state.consultationTypes,
                leadingAsset: DashIcons.cashHand,
                trailing: const PillBadge(
                  text: '+12% Today',
                  icon: Icons.trending_up_rounded,
                  color: AppColors.green,
                ),
                config: const DonutChartConfig(
                  size: 200,
                  strokeWidth: 24,
                  gapDegrees: 2,
                  centerValueColor: AppColors.blue,
                ),
              ),
              const SizedBox(height: 24),

              // ── Status Breakdown ────────────────────────────────────────
              const SectionHeader(
                iconAsset: DashIcons.clipboard,
                title: 'Status Breakdown',
              ),
              const SizedBox(height: 12),
              StatusBreakdown(items: state.statusBreakdown),
              const SizedBox(height: 24),

              // ── Status Distribution ─────────────────────────────────────
              BarChartCard(
                title: 'Status Distribution',
                state: state.statusDistribution,
                leadingAsset: DashIcons.barChart,
                trailing: const PillBadge(
                  text: 'Live',
                  iconAsset: DashIcons.barsLive,
                  color: AppColors.accent,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
