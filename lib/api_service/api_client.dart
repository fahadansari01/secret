// import 'package:dio/dio.dart';
// import 'package:retrofit/retrofit.dart';
//
// import '../modals/login_request.dart';
// import '../modals/login_responce.dart';
//
//
// part 'api_client.g.dart';
//
// @RestApi()
// abstract class ApiClient {
//
//   factory ApiClient(Dio dio,{String baseUrl}) = _ApiClient;
//
//   @POST("public.php?action=login")
//   Future<LoginResponse> login(
//       @Body() LoginRequest request,
//       );
//
// }