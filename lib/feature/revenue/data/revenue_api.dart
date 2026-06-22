import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../../../core/network/dashboard_request.dart';
import 'model/revenue_response.dart';

part 'revenue_api.g.dart';

@RestApi()
abstract class RevenueApi {
  factory RevenueApi(Dio dio, {String baseUrl}) = _RevenueApi;

  @POST('NewDashBoard/GetRevenueDashboard')
  Future<RevenueResponse> getRevenueDashboard(@Body() DashboardRequest request);
}
