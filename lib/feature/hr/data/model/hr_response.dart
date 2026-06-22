import '../../../../core/utils/converters.dart';
import '../../domain/entity/hr_data.dart';

/// Combined HR dashboard response.
///
/// Expected envelope (TODO: confirm keys and endpoint against the live API):
/// ```json
/// { "Root": {
///     "SummaryTd": { "TOTAL_STAFF":"312", "DOCTORS":"86", "NURSING":"148" },
///     "CategoryTd": [ { "CATEGORY":"Doctors", "COUNT":"86" }, … ]
/// } }
/// ```
class HrResponse {
  final int totalStaff;
  final int doctors;
  final int nursing;
  final List<StaffCategoryEntry> staffCategories;

  HrResponse({
    required this.totalStaff,
    required this.doctors,
    required this.nursing,
    required this.staffCategories,
  });

  factory HrResponse.fromJson(Map<String, dynamic> json) {
    final root = json['Root'];
    if (root is! Map<String, dynamic>) {
      return HrResponse(
        totalStaff: 0, doctors: 0, nursing: 0,
        staffCategories: const [],
      );
    }

    final s = unwrapObject(root['SummaryTd']);
    return HrResponse(
      totalStaff: asInt(s['TOTAL_STAFF']),
      doctors: asInt(s['DOCTORS']),
      nursing: asInt(s['NURSING']),
      staffCategories: unwrapList(root['CategoryTd'])
          .map((m) => StaffCategoryEntry(
                label: asStr(m['CATEGORY']),
                count: asInt(m['COUNT']),
              ))
          .toList(),
    );
  }

  HrData toDomain() => HrData(
        totalStaff: totalStaff,
        doctors: doctors,
        nursing: nursing,
        staffCategories: staffCategories,
      );
}
