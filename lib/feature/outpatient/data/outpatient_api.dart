import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../../core/network/dashboard_request.dart';
import 'model/outpatient_response.dart';

part 'outpatient_api.g.dart';

@RestApi()
abstract class OutpatientApi {
  factory OutpatientApi(Dio dio, {String baseUrl}) = _OutpatientApi;

  @POST('NewDashBoard/GetOutpatientDashboard')
  Future<OutpatientResponse> getOutpatientDashboard(
      @Body() DashboardRequest request);
}
