import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import 'model/main_data_response.dart';

part 'filter_api.g.dart';

@RestApi()
abstract class FilterApi {
  factory FilterApi(Dio dio, {String baseUrl}) = _FilterApi;

  @GET('NewDashBoard/loadMainData')
  Future<MainDataResponse> loadMainData(@Query('USER_ID') String userId);
}
