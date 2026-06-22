import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../../core/network/dashboard_request.dart';
import 'model/hr_response.dart';

part 'hr_api.g.dart';

@RestApi()
abstract class HrApi {
  factory HrApi(Dio dio, {String baseUrl}) = _HrApi;

  @POST('NewDashBoard/GetHrDashboard')
  Future<HrResponse> getHrDashboard(@Body() DashboardRequest request);
}
