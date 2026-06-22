import '../../../../core/widgets/charts/dashboard_charts.dart';
import '../../../../core/widgets/charts/donut_chart/donut_chart.dart';

/// Immutable snapshot of the HR Dashboard.
class HrState {
  /// Top summary counters.
  final int totalStaff;
  final int doctors;
  final int nursing;

  /// "Staff by Category" donut.
  final CardState<List<DonutSegment>> staffByCategory;

  const HrState({
    this.totalStaff = 0,
    this.doctors = 0,
    this.nursing = 0,
    this.staffByCategory = const CardLoading(),
  });

  HrState copyWith({
    int? totalStaff,
    int? doctors,
    int? nursing,
    CardState<List<DonutSegment>>? staffByCategory,
  }) {
    return HrState(
      totalStaff: totalStaff ?? this.totalStaff,
      doctors: doctors ?? this.doctors,
      nursing: nursing ?? this.nursing,
      staffByCategory: staffByCategory ?? this.staffByCategory,
    );
  }
}
