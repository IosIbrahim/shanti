import '../../../../core/core.dart';
import '../entity/operating_data.dart';

abstract class OperatingRepository {
  Future<Result<OperatingData>> getOperatingData();
}
