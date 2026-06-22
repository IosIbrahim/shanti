/// Domain data for the Outpatient Analytics dashboard.
class OutpatientData {
  /// Summary-card counters.
  final int totalToday;
  final int cashSummary;
  final int creditSummary;

  /// Donut chart: consultation counts by payment type (may differ from
  /// summary counters when the backend aggregates differently).
  final int cashConsultations;
  final int creditConsultations;

  /// Status grid + bar chart (shared data source).
  final List<OutpatientStatusEntry> statusBreakdown;

  const OutpatientData({
    required this.totalToday,
    required this.cashSummary,
    required this.creditSummary,
    required this.cashConsultations,
    required this.creditConsultations,
    required this.statusBreakdown,
  });
}

class OutpatientStatusEntry {
  final String label;
  final int count;
  const OutpatientStatusEntry({required this.label, required this.count});
}
