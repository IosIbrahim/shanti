/// Domain data for the Operating Room dashboard.
class OperatingData {
  final int totalProcedures;
  final int cashPayments;
  final int creditPayments;
  final List<OperatingDeptEntry> departments;

  const OperatingData({
    required this.totalProcedures,
    required this.cashPayments,
    required this.creditPayments,
    required this.departments,
  });
}

/// One department's procedure statistics.
///
/// [deptCode] is a short key from the backend (e.g. "SURG", "CATH", "ENDO")
/// that the cubit maps to an icon and gradient colours.
class OperatingDeptEntry {
  final String name;
  final String deptCode;
  final String totalLabel;
  final int total;
  final int cash;
  final int credit;
  final int completed;
  final int pending;
  final int cancelled;

  const OperatingDeptEntry({
    required this.name,
    required this.deptCode,
    required this.totalLabel,
    required this.total,
    required this.cash,
    required this.credit,
    required this.completed,
    required this.pending,
    required this.cancelled,
  });
}
