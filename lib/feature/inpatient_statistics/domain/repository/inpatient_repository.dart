import '../../../../core/core.dart';
import '../entity/inpatient_models.dart';

/// Contract for fetching the inpatient_statistics dashboard data. Each method returns a
/// [Result] so callers can handle success / failure uniformly.
abstract class InpatientRepository {
  Future<Result<BedCount>> getBedCount();

  Future<Result<BedStatus>> getCurrentBedStatus();

  Future<Result<UnitsOccupancy>> getUnitsOccupancy();

  /// Fetches one KPI per [codes] entry (e.g. ['221', '222']) in parallel,
  /// preserving the requested order.
  Future<Result<List<KpiValue>>> getKpiValues(List<String> codes);
}
