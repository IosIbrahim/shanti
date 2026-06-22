import '../../../../core/core.dart';
import '../entity/revenue_data.dart';

abstract class RevenueRepository {
  Future<Result<RevenueData>> getRevenueData();
}
