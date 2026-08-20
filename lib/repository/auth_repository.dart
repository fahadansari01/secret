//
// import '../api_service/api_client.dart';
// import '../api_service/dio_client.dart';
// import '../modals/login_request.dart';
// import '../modals/login_responce.dart';
//
//
// class AuthRepository {
//   final ApiClient _apiClient = ApiClient(DioClient.create());
//
//   Future<LoginResponse> login({
//     required String email,
//     required String password,
//     String? fcmToken,
//   }) async {
//     return await _apiClient.login(
//       LoginRequest(
//         email: email,
//         password: password,
//         fcm_token: fcmToken,
//       ),
//     );
//   }
//
//
// }