import 'package:flutter/material.dart';
import 'package:secret/login_signup/signup/signup_screen.dart';
import 'package:secret/utility/color_list.dart';
import 'main_screen.dart';

void main() {
  runApp(const MyApp());
}

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return ChangeNotifierProvider(
//       create: (_) => LoginProvider(),
//       child: MaterialApp(
//         title: 'Gulfwant : For Gulf Jobs',
//         theme: ThemeData(
//           colorScheme: ColorScheme.fromSeed(
//             seedColor: Appcolors.secondary,
//           ),
//         ),
//         home: const LoginScreen(),
//         debugShowCheckedModeBanner: false,
//       ),
//     );
//   }
// }

class MyApp extends StatelessWidget{
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Appcolors.secondary,
        ),
      ),
      home: MainScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}