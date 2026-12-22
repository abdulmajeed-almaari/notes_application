 
// import 'package:flutter/material.dart';
// import 'package:notes_application/theame/app_theame.dart';
// import 'screens/home_screen.dart';


// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,

//       title: 'ملاحظاتي',

//       theme: AppTheme.lightTheme,

//       home: const HomeScreen(),
//     );
//   }
// }
















import 'package:flutter/material.dart';
import 'package:notes_application/Screens/home_screen.dart';
import 'package:notes_application/theame/app_theame.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
       theme: AppTheme.lightTheme,

      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        );
      },

      home: const HomeScreen(),
    );
  }
}
