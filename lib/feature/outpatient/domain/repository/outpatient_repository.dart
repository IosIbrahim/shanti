import '../../../../core/core.dart';
import '../entity/outpatient_data.dart';

abstract class OutpatientRepository {
  Future<Result<OutpatientData>> getOutpatientData();
}
