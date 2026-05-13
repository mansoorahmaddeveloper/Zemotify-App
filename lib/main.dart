// import 'package:flutter/material.dart';
// import 'package:practice_app/main_screen.dart';
// // import 'package:practice_app/workspace.dart';
// import 'package:practice_app/Models/workspace_model.dart';
// import 'package:practice_app/workspace.dart';
// import 'package:practice_app/login_page.dart';
// import 'package:practice_app/projects.dart';
//
// void main(){
//   runApp(
//       MaterialApp(
//         debugShowCheckedModeBanner: false,
//         home: LoginPage(),
//       ),
//   );
// }
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:practice_app/login_page.dart';
import 'providers/auth_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Task App',

      /// 🔥 THIS FIXES YOUR ERROR
      home: const LoginPage(),
    );
  }
}