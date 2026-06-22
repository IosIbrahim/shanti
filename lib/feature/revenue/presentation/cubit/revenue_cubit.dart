import '../../../../core/core.dart';
import '../../../../core/dashboard/dashboard_cubit.dart';
import '../../../../core/widgets/charts/dashboard_charts.dart';
import '../../../../core/widgets/charts/donut_chart/donut_chart.dart';
import '../../../../core/widgets/dashboard/dash_icons.dart';
import '../../../../core/widgets/dashboard/metric_cards.dart';
import '../../domain/entity/revenue_data.dart';
import '../../domain/usecase/get_revenue_data_usecase.dart';
import 'revenue_state.dart';

class RevenueCubit extends DashboardCubit<RevenueState> {
  final GetRevenueDataUseCase _getData;

  RevenueCubit(this._getData) : super(const RevenueState());

  @override
  RevenueState withChartsLoading() =>
      state.copyWith(cashVsCredit: const CardLoading());

  @override
  Future<RevenueState> fetch() async {
    final result = await _getData(const NoParams());
    return result.when(
      success: _toState,
      error: (f) => state.copyWith(
        cashVsCredit: CardError(message: f.message, onRetry: () { load(); }),
      ),
    );
  }

  RevenueState _toState(RevenueData data) => RevenueState(
        totalRevenue: _fmt(data.totalRevenue),
        cash: _fmt(data.cashAmount),
        credit: _fmt(data.creditAmount),
        cashVsCredit: CardData([
          DonutSegment(label: 'Cash', value: data.cashAmount, color: AppColors.green),
          DonutSegment(label: 'Credit', value: data.creditAmount, color: AppColors.purple),
        ]),
        monthlyTrends: data.trends
            .map((t) => MetricItem(
                  value: t.value,
                  label: t.label,
                  iconAsset: t.trendUp ? DashIcons.trendUp : DashIcons.trendDown,
                  color: t.trendUp ? AppColors.green : AppColors.coral,
                  colorEnd: t.trendUp ? AppColors.greenDark : AppColors.coralDark,
                ))
            .toList(),
      );

  static String _fmt(double v) {
    if (v >= 1e6) return '\$${(v / 1e6).toStringAsFixed(1)}M';
    if (v >= 1e3) return '\$${(v / 1e3).toStringAsFixed(0)}K';
    return '\$${v.toStringAsFixed(0)}';
  }
}
