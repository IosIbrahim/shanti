import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/di.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/charts/dashboard_charts.dart';
import '../../../../core/widgets/charts/donut_chart/donut_chart.dart';
import '../../../../core/widgets/dashboard/dashboard.dart';
import '../../../filter/presentation/widgets/filter_sheet.dart';
import '../cubit/operating_cubit.dart';
import '../cubit/operating_state.dart';

/// Operating Room dashboard.
///
/// Built on the shared [DashboardScaffold], with per-department blocks
/// ([DepartmentCard]). Charts come from `core/widgets/charts`.
class OperatingScreen extends StatelessWidget {
  const OperatingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<OperatingCubit>(
      create: (_) => instance<OperatingCubit>()..load(),
      child: BlocBuilder<OperatingCubit, OperatingState>(
        builder: (context, state) {
          return DashboardScaffold(
            title: 'Operating Room',
            subtitle: 'Surgery & Procedure Dashboard',
            onFilter: () => openDashboardFilter(
              context,
              () => context.read<OperatingCubit>().load(),
            ),
            cards: [
              SummaryCardData(
                iconAsset: DashIcons.scissors,
                value: '${state.totalProcedures}',
                label: 'Total Procedures',
                color: AppColors.blue,
                valueColor: AppColors.blue,
              ),
              SummaryCardData(
                iconAsset: DashIcons.cash,
                value: '${state.cash}',
                label: 'CASH',
                color: AppColors.green,
                valueColor: AppColors.green,
              ),
              SummaryCardData(
                iconAsset: DashIcons.creditCard,
                value: '${state.credit}',
                label: 'Credit',
                color: AppColors.purple,
                valueColor: AppColors.purple,
              ),
            ],
            children: [
              // ── Overall Payment ─────────────────────────────────────────
              const SectionHeader(
                iconAsset: DashIcons.pie,
                title: 'Overall Payment',
              ),
              const SizedBox(height: 12),
              DonutChartCard(
                title: 'Cash vs Credit',
                state: state.overallPayment,
                leadingAsset: DashIcons.cashHand,
                trailing: const PillBadge(
                  text: 'All Depts',
                  iconAsset: DashIcons.barsLive,
                  color: AppColors.accent,
                ),
                config: const DonutChartConfig(
                  size: 200,
                  strokeWidth: 24,
                  gapDegrees: 2,
                  centerValueColor: AppColors.blue,
                ),
              ),
              const SizedBox(height: 24),

              // ── Department blocks ───────────────────────────────────────
              for (final dept in state.departments) ...[
                DepartmentCard(data: dept),
                const SizedBox(height: 16),
              ],
            ],
          );
        },
      ),
    );
  }
}
