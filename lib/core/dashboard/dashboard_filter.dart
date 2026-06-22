import 'package:easy_localization/easy_localization.dart';

/// The active dashboard filter, shared by every dashboard screen.
///
/// Mirrors the parameters the backend understands on the `NewDashBoard/*`
/// endpoints:
///   • [branchId]  → `BRANCH_ID` (null falls back to the session default branch)
///   • [dateFlag]  → `P_DATE_FLAG` (an id from `DASHBOARD_MEDICAL_DATE_FLAG`)
///   • [fromDate]/[toDate] → `P_FROM_DATE`/`P_TO_DATE`, only meaningful when the
///     selected flag is the "Period" option ([periodFlag]).
class DashboardFilter {
  /// `P_DATE_FLAG` id for the "Today" option — the app default.
  static const todayFlag = '1';

  /// `P_DATE_FLAG` id for the custom "Period" option, which uses [fromDate] and
  /// [toDate].
  static const periodFlag = '9';

  final String? branchId;
  final String dateFlag;
  final DateTime? fromDate;
  final DateTime? toDate;

  const DashboardFilter({
    this.branchId,
    this.dateFlag = todayFlag,
    this.fromDate,
    this.toDate,
  });

  /// The app default: Today, default branch, no custom range.
  static const initial = DashboardFilter();

  bool get isPeriod => dateFlag == periodFlag;

  // The backend expects P_FROM_DATE / P_TO_DATE as dd/MM/yyyy.
  String get fromDateApi => _fmt(fromDate);
  String get toDateApi => _fmt(toDate);

  static String _fmt(DateTime? d) =>
      d == null ? '' : DateFormat('dd/MM/yyyy').format(d);

  DashboardFilter copyWith({
    String? branchId,
    String? dateFlag,
    DateTime? fromDate,
    DateTime? toDate,
  }) =>
      DashboardFilter(
        branchId: branchId ?? this.branchId,
        dateFlag: dateFlag ?? this.dateFlag,
        fromDate: fromDate ?? this.fromDate,
        toDate: toDate ?? this.toDate,
      );

  @override
  bool operator ==(Object other) =>
      other is DashboardFilter &&
      other.branchId == branchId &&
      other.dateFlag == dateFlag &&
      other.fromDate == fromDate &&
      other.toDate == toDate;

  @override
  int get hashCode => Object.hash(branchId, dateFlag, fromDate, toDate);
}
