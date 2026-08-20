// import 'package:json_annotation/json_annotation.dart';
//
//
//
// @JsonSerializable()
// class LoginResponse {
//   final bool error;
//   final String message;
//   final String? token;
//   final User? user;
//
//   LoginResponse({
//     required this.error,
//     required this.message,
//     this.token,
//     this.user,
//   });
//
//   factory LoginResponse.fromJson(Map<String, dynamic> json) =>
//       _$LoginResponseFromJson(json);
//
//   Map<String, dynamic> toJson() => _$LoginResponseToJson(this);
// }
//
// @JsonSerializable()
// class User {
//   final String id;
//   final String name;
//   final String email;
//   final String? contact;
//   final String? job;
//   final String? profilepicture;
//   final String? CountryCode;
//
//   User({
//     required this.id,
//     required this.name,
//     required this.email,
//     this.contact,
//     this.job,
//     this.profilepicture,
//     this.CountryCode,
//   });
//
//   factory User.fromJson(Map<String, dynamic> json) =>
//       _$UserFromJson(json);
//
//   Map<String, dynamic> toJson() => _$UserToJson(this);
// }