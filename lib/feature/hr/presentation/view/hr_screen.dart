import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/di.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/charts/dashboard_charts.dart';
import '../../../../core/widgets/charts/donut_chart/donut_chart.dart';
import '../../../../core/widgets/dashboard/dashboard.dart';
import '../../../filter/presentation/widgets/filter_sheet.dart';
import '../cubit/hr_cubit.dart';
import '../cubit/hr_state.dart';

/// HR Dashboard.
///
/// Built on the shared [DashboardScaffold] — same structure and scroll
/// behavior as the other dashboards. Charts come from `core/widgets/charts`.
class HrScreen extends StatelessWidget {
  const HrScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<HrCubit>(
      create: (_) => instance<HrCubit>()..load(),
      child: BlocBuilder<HrCubit, HrState>(
        builder: (context, state) {
          return DashboardScaffold(
            title: 'HR Dashboard',
            subtitle: 'Staff Management & Overview',
            onFilter: () => openDashboardFilter(
              context,
              () => context.read<HrCubit>().load(),
            ),
            cards: [
              SummaryCardData(
                iconAsset: DashIcons.totalStaff,
                value: '${state.totalStaff}',
                label: 'Total Staff',
                color: AppColors.blue,
                valueColor: AppColors.blue,
                valueFontSize: 24,
              ),
              SummaryCardData(
                iconAsset: DashIcons.doctors,
                value: '${state.doctors}',
                label: 'DOCTORS',
                color: AppColors.green,
                valueColor: AppColors.green,
                valueFontSize: 24,
              ),
              SummaryCardData(
                iconAsset: DashIcons.nursing,
                value: '${state.nursing}',
                label: 'Nursing',
                color: AppColors.purple,
                valueColor: AppColors.purple,
                valueFontSize: 24,
              ),
            ],
            children: [
              // ── Staff Distribution ──────────────────────────────────────
              const SectionHeader(
                iconAsset: DashIcons.pie,
                title: 'Staff Distribution',
              ),
              const SizedBox(height: 12),
              DonutChartCard(
                title: 'Staff by Category',
                state: state.staffByCategory,
                leadingAsset: DashIcons.staffCategory,
                trailing: const PillBadge(
                  text: 'live',
                  iconAsset: DashIcons.barsLive,
                  color: AppColors.accent,
                ),
                config: const DonutChartConfig(
                  size: 200,
                  strokeWidth: 24,
                  gapDegrees: 2,
                  centerLabel: 'TOTAL STAFF',
                  centerValueColor: AppColors.blue,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
