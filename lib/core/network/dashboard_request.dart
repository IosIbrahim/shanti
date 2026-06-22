import '../dashboard/dashboard_filter.dart';
import '../session/user_session.dart';

/// Shared request body for every dashboard API endpoint.
///
/// Each backend endpoint requires the same session fields.
/// Override [deptType] when an endpoint supports department filtering.
class DashboardRequest {
  final String hospId;
  final String branchId;
  final String userId;
  final String pDateFlag;
  final String deptType;

  /// Only sent for the `GetKPIValues` endpoint; omitted entirely otherwise.
  final String? kpiCode;

  /// Custom range bounds, only sent when non-empty (i.e. the "Period" flag).
  final String pFromDate;
  final String pToDate;

  const DashboardRequest({
    required this.hospId,
    required this.branchId,
    required this.userId,
    this.pDateFlag = '1',
    this.deptType = '0',
    this.kpiCode,
    this.pFromDate = '',
    this.pToDate = '',
  });

  /// Builds the body from the logged-in [session] with the active [filter]
  /// overlaid: the filter's branch/date-flag/range win, falling back to the
  /// session's default branch when no branch is picked.
  factory DashboardRequest.fromSession(
    UserSession? session,
    DashboardFilter filter, {
    String deptType = '0',
    String? kpiCode,
  }) =>
      DashboardRequest(
        hospId: session?.hospId ?? '',
        branchId: filter.branchId ?? session?.defaultBranch ?? '',
        userId: session?.userId ?? '',
        pDateFlag: filter.dateFlag,
        deptType: deptType,
        kpiCode: kpiCode,
        pFromDate: filter.isPeriod ? filter.fromDateApi : '',
        pToDate: filter.isPeriod ? filter.toDateApi : '',
      );

  Map<String, dynamic> toJson() => {
        'HOSP_ID': hospId,
        'BRANCH_ID': branchId,
        'USER_ID': userId,
        'P_DATE_FLAG': pDateFlag,
        'DEPT_TYPE': deptType,
        if (kpiCode != null) 'KPI_CODE': kpiCode,
        if (pFromDate.isNotEmpty) 'P_FROM_DATE': pFromDate,
        if (pToDate.isNotEmpty) 'P_TO_DATE': pToDate,
      };
}
