/// Domain data for the Revenue Dashboard.
class RevenueData {
  final double totalRevenue;
  final double cashAmount;
  final double creditAmount;
  final List<RevenueTrendEntry> trends;

  const RevenueData({
    required this.totalRevenue,
    required this.cashAmount,
    required this.creditAmount,
    required this.trends,
  });
}

/// One monthly-trend tile in the Revenue Dashboard.
///
/// [value] is already a formatted display string (e.g. "+18%", "-5%").
class RevenueTrendEntry {
  final String label;
  final String value;
  final bool trendUp;

  const RevenueTrendEntry({
    required this.label,
    required this.value,
    required this.trendUp,
  });
}
