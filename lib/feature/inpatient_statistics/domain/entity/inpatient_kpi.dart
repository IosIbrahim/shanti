/// The KPIs shown in the Key Metrics row, each tied to its backend KPI code.
///
/// Centralizes the code↔tile mapping so the request list (in the bloc) and the
/// per-tile lookup (in the widget) stay in sync — previously the codes `'221'`
/// and `'222'` were hardcoded in both places.
enum InpatientKpi {
  /// Average Length Of Stay.
  alos('221'),

  /// Bed Turnover.
  bedTurnover('222');

  const InpatientKpi(this.code);

  /// Backend `KPI_CODE` requested for this metric.
  final String code;

  /// Codes to request, in tile order.
  static List<String> get codes => values.map((kpi) => kpi.code).toList();
}
