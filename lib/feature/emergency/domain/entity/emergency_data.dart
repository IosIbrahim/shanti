/// Domain data for the Emergency Room dashboard.
class EmergencyData {
  final int totalEr;
  final int saudiCount;
  final int nonSaudiCount;
  final int cashPayments;
  final int creditPayments;
  final List<EmergencyStatusEntry> statusBreakdown;
  final List<EmergencyNationalityEntry> nationalityBreakdown;

  const EmergencyData({
    required this.totalEr,
    required this.saudiCount,
    required this.nonSaudiCount,
    required this.cashPayments,
    required this.creditPayments,
    required this.statusBreakdown,
    required this.nationalityBreakdown,
  });
}

class EmergencyStatusEntry {
  final String label;
  final int count;
  const EmergencyStatusEntry({required this.label, required this.count});
}

class EmergencyNationalityEntry {
  final String name;
  final int count;
  const EmergencyNationalityEntry({required this.name, required this.count});
}
