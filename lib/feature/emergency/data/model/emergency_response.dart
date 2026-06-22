import '../../../../core/utils/converters.dart';
import '../../domain/entity/emergency_data.dart';

/// Combined ER dashboard response.
///
/// Expected envelope (TODO: confirm keys and endpoint against the live API):
/// ```json
/// { "Root": {
///     "SummaryTd": { "TOTAL_ER":"200", "SAUDI":"178", "NON_SAUDI":"12",
///                    "CASH":"198", "CREDIT":"144" },
///     "StatusTd":      [ { "STATUS_NAME":"New Arrival", "COUNT":"156" }, … ],
///     "NationalityTd": [ { "NATIONALITY":"Saudi",       "COUNT":"105" }, … ]
/// } }
/// ```
class EmergencyResponse {
  final int totalEr;
  final int saudiCount;
  final int nonSaudiCount;
  final int cashPayments;
  final int creditPayments;
  final List<EmergencyStatusEntry> statusBreakdown;
  final List<EmergencyNationalityEntry> nationalityBreakdown;

  EmergencyResponse({
    required this.totalEr,
    required this.saudiCount,
    required this.nonSaudiCount,
    required this.cashPayments,
    required this.creditPayments,
    required this.statusBreakdown,
    required this.nationalityBreakdown,
  });

  factory EmergencyResponse.fromJson(Map<String, dynamic> json) {
    final root = json['Root'];
    if (root is! Map<String, dynamic>) {
      return EmergencyResponse(
        totalEr: 0, saudiCount: 0, nonSaudiCount: 0,
        cashPayments: 0, creditPayments: 0,
        statusBreakdown: const [], nationalityBreakdown: const [],
      );
    }

    final s = unwrapObject(root['SummaryTd']);
    return EmergencyResponse(
      totalEr: asInt(s['TOTAL_ER']),
      saudiCount: asInt(s['SAUDI']),
      nonSaudiCount: asInt(s['NON_SAUDI']),
      cashPayments: asInt(s['CASH']),
      creditPayments: asInt(s['CREDIT']),
      statusBreakdown: unwrapList(root['StatusTd'])
          .map((m) => EmergencyStatusEntry(
                label: asStr(m['STATUS_NAME']),
                count: asInt(m['COUNT']),
              ))
          .toList(),
      nationalityBreakdown: unwrapList(root['NationalityTd'])
          .map((m) => EmergencyNationalityEntry(
                name: asStr(m['NATIONALITY']),
                count: asInt(m['COUNT']),
              ))
          .toList(),
    );
  }

  EmergencyData toDomain() => EmergencyData(
        totalEr: totalEr,
        saudiCount: saudiCount,
        nonSaudiCount: nonSaudiCount,
        cashPayments: cashPayments,
        creditPayments: creditPayments,
        statusBreakdown: statusBreakdown,
        nationalityBreakdown: nationalityBreakdown,
      );
}
