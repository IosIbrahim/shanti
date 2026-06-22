import '../../../../core/utils/converters.dart';
import '../../domain/entity/operating_data.dart';

/// Combined Operating Room dashboard response.
///
/// Expected envelope (TODO: confirm keys and endpoint against the live API):
/// ```json
/// { "Root": {
///     "SummaryTd": { "TOTAL_PROCEDURES":"200", "CASH":"178", "CREDIT":"12" },
///     "DeptTd": [
///       { "DEPT_NAME":"General Surgery", "DEPT_CODE":"SURG",
///         "DEPT_LABEL":"Total Surgical Operations",
///         "TOTAL":"78", "CASH":"35", "CREDIT":"33",
///         "COMPLETED":"62", "PENDING":"12", "CANCELLED":"4" },
///       …
///     ]
/// } }
/// ```
class OperatingResponse {
  final int totalProcedures;
  final int cashPayments;
  final int creditPayments;
  final List<OperatingDeptEntry> departments;

  OperatingResponse({
    required this.totalProcedures,
    required this.cashPayments,
    required this.creditPayments,
    required this.departments,
  });

  factory OperatingResponse.fromJson(Map<String, dynamic> json) {
    final root = json['Root'];
    if (root is! Map<String, dynamic>) {
      return OperatingResponse(
        totalProcedures: 0, cashPayments: 0, creditPayments: 0,
        departments: const [],
      );
    }

    final s = unwrapObject(root['SummaryTd']);
    return OperatingResponse(
      totalProcedures: asInt(s['TOTAL_PROCEDURES']),
      cashPayments: asInt(s['CASH']),
      creditPayments: asInt(s['CREDIT']),
      departments: unwrapList(root['DeptTd'])
          .map((m) => OperatingDeptEntry(
                name: asStr(m['DEPT_NAME']),
                deptCode: asStr(m['DEPT_CODE']),
                totalLabel: asStr(m['DEPT_LABEL']),
                total: asInt(m['TOTAL']),
                cash: asInt(m['CASH']),
                credit: asInt(m['CREDIT']),
                completed: asInt(m['COMPLETED']),
                pending: asInt(m['PENDING']),
                cancelled: asInt(m['CANCELLED']),
              ))
          .toList(),
    );
  }

  OperatingData toDomain() => OperatingData(
        totalProcedures: totalProcedures,
        cashPayments: cashPayments,
        creditPayments: creditPayments,
        departments: departments,
      );
}
