import '../../../../core/utils/converters.dart';
import '../../domain/entity/filter_options.dart';

/// Parses the `NewDashBoard/loadMainData` envelope into [MainData].
///
/// The body nests every lookup under `Root`, and each lookup is itself an
/// envelope (`USER_BRANCHES` → `USER_BRANCHES_ROW` → [rows]). [unwrapList]
/// collapses those single-key wrappers and tolerates the backend habit of
/// returning a 1-element list as a bare object.
class MainDataResponse {
  final MainData data;

  const MainDataResponse(this.data);

  factory MainDataResponse.fromJson(Map<String, dynamic> json) {
    // `Root` is a plain container of named lookups (not a single-key envelope),
    // so read it directly rather than through [unwrapObject], which would
    // over-walk a Root that happens to hold only one lookup.
    final root = json['Root'];
    final rootMap = root is Map<String, dynamic> ? root : const {};

    List<FilterOption> options(String key) =>
        unwrapList(rootMap[key]).map(_toOption).toList();

    return MainDataResponse(MainData(
      branches: options('USER_BRANCHES'),
      periods: options('DASHBOARD_MEDICAL_DATE_FLAG'),
    ));
  }

  static FilterOption _toOption(Map<String, dynamic> row) => FilterOption(
        id: asIdStr(row['ID']),
        nameAr: asStr(row['NAME_AR']),
        nameEn: asStr(row['NAME_EN']),
      );
}
