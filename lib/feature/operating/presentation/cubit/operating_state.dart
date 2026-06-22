import '../../../../core/widgets/charts/dashboard_charts.dart';
import '../../../../core/widgets/charts/donut_chart/donut_chart.dart';
import '../../../../core/widgets/dashboard/department_card.dart';

/// Immutable snapshot of the Operating Room dashboard.
class OperatingState {
  /// Top summary counters.
  final int totalProcedures;
  final int cash;
  final int credit;

  /// "Overall Payment" donut (Cash vs Credit).
  final CardState<List<DonutSegment>> overallPayment;

  /// Per-department blocks (General Surgery, Catheterization, Endoscopy).
  final List<DepartmentData> departments;

  const OperatingState({
    this.totalProcedures = 0,
    this.cash = 0,
    this.credit = 0,
    this.overallPayment = const CardLoading(),
    this.departments = const [],
  });

  OperatingState copyWith({
    int? totalProcedures,
    int? cash,
    int? credit,
    CardState<List<DonutSegment>>? overallPayment,
    List<DepartmentData>? departments,
  }) {
    return OperatingState(
      totalProcedures: totalProcedures ?? this.totalProcedures,
      cash: cash ?? this.cash,
      credit: credit ?? this.credit,
      overallPayment: overallPayment ?? this.overallPayment,
      departments: departments ?? this.departments,
    );
  }
}
