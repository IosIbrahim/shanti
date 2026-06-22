import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/di.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/charts/dashboard_charts.dart';
import '../../../../core/widgets/charts/donut_chart/donut_chart.dart';
import '../../../../core/widgets/dashboard/dashboard.dart';
import '../../../filter/presentation/widgets/filter_sheet.dart';
import '../cubit/revenue_cubit.dart';
import '../cubit/revenue_state.dart';

/// Revenue Dashboard.
///
/// Built on the shared [DashboardScaffold]. The donut formats its values as
/// currency (`$` prefix + K/M suffix); charts come from `core/widgets/charts`.
class RevenueScreen extends StatelessWidget {
  const RevenueScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<RevenueCubit>(
      create: (_) => instance<RevenueCubit>()..load(),
      child: BlocBuilder<RevenueCubit, RevenueState>(
        builder: (context, state) {
          return DashboardScaffold(
            title: 'Revenue Dashboard',
            subtitle: 'Financial Overview & Analytics',
            onFilter: () => openDashboardFilter(
              context,
              () => context.read<RevenueCubit>().load(),
            ),
            cards: [
              SummaryCardData(
                iconAsset: DashIcons.moneyBag,
                value: state.totalRevenue,
                label: 'Total Revenue',
                color: AppColors.blue,
                valueColor: AppColors.blue,
                valueFontSize: 22,
              ),
              SummaryCardData(
                iconAsset: DashIcons.cash,
                value: state.cash,
                label: 'CASH',
                color: AppColors.green,
                valueColor: AppColors.green,
                valueFontSize: 22,
              ),
              SummaryCardData(
                iconAsset: DashIcons.creditCard,
                value: state.credit,
                label: 'Credit',
                color: AppColors.purple,
                valueColor: AppColors.purple,
                valueFontSize: 22,
              ),
            ],
            children: [
              // ── Revenue Distribution ────────────────────────────────────
              const SectionHeader(
                iconAsset: DashIcons.pie,
                title: 'Revenue Distribution',
              ),
              const SizedBox(height: 12),
              DonutChartCard(
                title: 'Cash vs Credit',
                state: state.cashVsCredit,
                leadingAsset: DashIcons.staffCategory,
                trailing: const PillBadge(
                  text: '+12% This Month',
                  icon: Icons.trending_up_rounded,
                  color: AppColors.green,
                ),
                config: const DonutChartConfig(
                  size: 200,
                  strokeWidth: 24,
                  gapDegrees: 2,
                  centerValueColor: AppColors.blue,
                  valuePrefix: '\$',
                  centerValueFontSize: 30,
                ),
              ),
              const SizedBox(height: 24),

              // ── Monthly Trends ──────────────────────────────────────────
              const SectionHeader(
                iconAsset: DashIcons.pie,
                title: 'Monthly Trends',
              ),
              const SizedBox(height: 12),
              MetricCards(items: state.monthlyTrends),
            ],
          );
        },
      ),
    );
  }
}
