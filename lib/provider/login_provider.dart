// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import '../repository/auth_repository.dart';
//
// class LoginProvider extends ChangeNotifier {
//
//   final AuthRepository _repository = AuthRepository();
//
//   bool isLoading = false;
//   String? errorMessage;
//
//   Future<bool> login({
//     required String email,
//     required String password,
//     String userType = 'jobseeker',
//     String? fcmToken,
//   }) async {
//
//     isLoading = true;
//     errorMessage = null;
//     notifyListeners();
//
//     try {
//
//       final response = await _repository.login(
//         email: email,
//         password: password,
//         fcmToken: fcmToken,
//       );
//
//       if (!response.error) {
//
//         final prefs = await SharedPreferences.getInstance();
//
//         await prefs.setString(
//           "jwt_token",
//           response.token ?? "",
//         );
//
//         await prefs.setString(
//           "iduser",
//           response.user?.id ?? "",
//         );
//
//         isLoading = false;
//         notifyListeners();
//
//         return true;
//
//       } else {
//
//         errorMessage = response.message;
//
//       }
//
//     } catch (e) {
//
//       errorMessage = e.toString();
//
//     }
//
//     isLoading = false;
//     notifyListeners();
//
//     return false;
//   }
// }