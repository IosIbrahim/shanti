import '../../../../core/utils/converters.dart';
import '../../domain/entity/outpatient_data.dart';

/// Combined Outpatient dashboard response.
///
/// Expected envelope (TODO: confirm keys and endpoint against the live API):
/// ```json
/// { "Root": {
///     "SummaryTd": { "TOTAL_TODAY":"200", "CASH_SUMMARY":"178",
///                    "CREDIT_SUMMARY":"12", "CASH_CONSULT":"218",
///                    "CREDIT_CONSULT":"124" },
///     "StatusTd": [ { "STATUS_NAME":"New Consultation", "COUNT":"156" }, … ]
/// } }
/// ```
class OutpatientResponse {
  final int totalToday;
  final int cashSummary;
  final int creditSummary;
  final int cashConsultations;
  final int creditConsultations;
  final List<OutpatientStatusEntry> statusBreakdown;

  OutpatientResponse({
    required this.totalToday,
    required this.cashSummary,
    required this.creditSummary,
    required this.cashConsultations,
    required this.creditConsultations,
    required this.statusBreakdown,
  });

  factory OutpatientResponse.fromJson(Map<String, dynamic> json) {
    final root = json['Root'];
    if (root is! Map<String, dynamic>) {
      return OutpatientResponse(
        totalToday: 0, cashSummary: 0, creditSummary: 0,
        cashConsultations: 0, creditConsultations: 0,
        statusBreakdown: const [],
      );
    }

    final s = unwrapObject(root['SummaryTd']);
    return OutpatientResponse(
      totalToday: asInt(s['TOTAL_TODAY']),
      cashSummary: asInt(s['CASH_SUMMARY']),
      creditSummary: asInt(s['CREDIT_SUMMARY']),
      cashConsultations: asInt(s['CASH_CONSULT']),
      creditConsultations: asInt(s['CREDIT_CONSULT']),
      statusBreakdown: unwrapList(root['StatusTd'])
          .map((m) => OutpatientStatusEntry(
                label: asStr(m['STATUS_NAME']),
                count: asInt(m['COUNT']),
              ))
          .toList(),
    );
  }

  OutpatientData toDomain() => OutpatientData(
        totalToday: totalToday,
        cashSummary: cashSummary,
        creditSummary: creditSummary,
        cashConsultations: cashConsultations,
        creditConsultations: creditConsultations,
        statusBreakdown: statusBreakdown,
      );
}
