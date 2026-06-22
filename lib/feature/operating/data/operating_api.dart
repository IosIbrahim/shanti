import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../../core/network/dashboard_request.dart';
import 'model/operating_response.dart';

part 'operating_api.g.dart';

@RestApi()
abstract class OperatingApi {
  factory OperatingApi(Dio dio, {String baseUrl}) = _OperatingApi;

  @POST('NewDashBoard/GetOrDashboard')
  Future<OperatingResponse> getOperatingDashboard(
      @Body() DashboardRequest request);
}
