import '../../../../core/widgets/charts/dashboard_charts.dart';
import '../../../../core/widgets/charts/donut_chart/donut_chart.dart';
import '../../../../core/widgets/dashboard/status_item.dart';

/// Immutable snapshot of the Outpatient Analytics dashboard.
///
/// Chart sections are exposed as [CardState] so the reusable chart cards in
/// `core/widgets/charts` can render loading / error / data states directly.
class OutpatientState {
  /// Top summary counters.
  final int totalToday;
  final int cashCount;
  final int creditCount;

  /// "Consultation Types" donut (Cash vs Credit).
  final CardState<List<DonutSegment>> consultationTypes;

  /// "Status Breakdown" grid tiles.
  final List<StatusItem> statusBreakdown;

  /// "Status Distribution" bar chart.
  final CardState<List<BarItem>> statusDistribution;

  const OutpatientState({
    this.totalToday = 0,
    this.cashCount = 0,
    this.creditCount = 0,
    this.consultationTypes = const CardLoading(),
    this.statusBreakdown = const [],
    this.statusDistribution = const CardLoading(),
  });

  OutpatientState copyWith({
    int? totalToday,
    int? cashCount,
    int? creditCount,
    CardState<List<DonutSegment>>? consultationTypes,
    List<StatusItem>? statusBreakdown,
    CardState<List<BarItem>>? statusDistribution,
  }) {
    return OutpatientState(
      totalToday: totalToday ?? this.totalToday,
      cashCount: cashCount ?? this.cashCount,
      creditCount: creditCount ?? this.creditCount,
      consultationTypes: consultationTypes ?? this.consultationTypes,
      statusBreakdown: statusBreakdown ?? this.statusBreakdown,
      statusDistribution: statusDistribution ?? this.statusDistribution,
    );
  }
}
