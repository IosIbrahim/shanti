import '../../../../core/widgets/charts/dashboard_charts.dart';
import '../../../../core/widgets/charts/donut_chart/donut_chart.dart';
import '../../../../core/widgets/dashboard/metric_cards.dart';

/// Immutable snapshot of the Revenue Dashboard.
class RevenueState {
  /// Top summary counters (display strings, e.g. "$2.4M").
  final String totalRevenue;
  final String cash;
  final String credit;

  /// "Cash vs Credit" donut (raw values; formatted as currency by the chart).
  final CardState<List<DonutSegment>> cashVsCredit;

  /// "Monthly Trends" tiles.
  final List<MetricItem> monthlyTrends;

  const RevenueState({
    this.totalRevenue = '',
    this.cash = '',
    this.credit = '',
    this.cashVsCredit = const CardLoading(),
    this.monthlyTrends = const [],
  });

  RevenueState copyWith({
    String? totalRevenue,
    String? cash,
    String? credit,
    CardState<List<DonutSegment>>? cashVsCredit,
    List<MetricItem>? monthlyTrends,
  }) {
    return RevenueState(
      totalRevenue: totalRevenue ?? this.totalRevenue,
      cash: cash ?? this.cash,
      credit: credit ?? this.credit,
      cashVsCredit: cashVsCredit ?? this.cashVsCredit,
      monthlyTrends: monthlyTrends ?? this.monthlyTrends,
    );
  }
}
