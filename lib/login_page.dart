// import 'package:flutter/material.dart';
// import 'package:practice_app/Widgets/CustomTextField.dart';
// void main() {
//   runApp(const LoginPage());
// }
//
// class LoginPage extends StatelessWidget {
//   const LoginPage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Scaffold(
//         body: Container(
//           width: double.infinity,
//           height: double.infinity,
//           color: Colors.white,
//           child: SingleChildScrollView(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.start,
//               children: [
//                 const SizedBox(height: 70),
//                 Image.asset('assets/images/img.png', width: 95, height: 95),
//                 const Text(
//                   'Welcome Back',
//                   textAlign: TextAlign.center,
//                   style: TextStyle(
//                     fontSize: 24,
//                     fontWeight: FontWeight.bold,
//                     color: Color(0xFF101828),
//                   ),
//                 ),
//                 const SizedBox(height: 7),
//                 const Text(
//                   'Sign in to your task management workspace',
//                   textAlign: TextAlign.center,
//                   style: TextStyle(
//                     fontSize: 14,
//                     height: 2,
//                     fontWeight: FontWeight.w400,
//                     color: Color.fromRGBO(74, 85, 101, 1),
//                   ),
//                 ),
//                 Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: Container(
//                     margin: EdgeInsets.only(top: 25),
//                     padding: EdgeInsets.all(15), // combine outer+inner margin
//                     decoration: BoxDecoration(
//                       color: Color.fromRGBO(239, 246, 255, 1),
//                       borderRadius: BorderRadius.circular(20),
//                     ),
//                     child: Row(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Image.asset(
//                           'assets/images/img_1.png',
//                           height: 41,
//                           width: 46,
//                         ),
//                         SizedBox(width: 10), // spacing between image and texts
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 'Try Demo Account',
//                                 style: TextStyle(fontWeight: FontWeight.bold),
//                               ),
//                               Text(
//                                 'Quick access with pre-loaded data',
//                                 style: TextStyle(color: Colors.grey[700]),
//                               ),
//                               TextButton(
//                                 style: TextButton.styleFrom(
//                                   padding: EdgeInsets.zero,
//                                   minimumSize: Size.zero,
//                                   tapTargetSize:
//                                       MaterialTapTargetSize.shrinkWrap,
//                                 ),
//                                 onPressed: () {},
//                                 child: Text('Login as Ahmad (Demo)'),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//                 // ----------------- LOGIN FORM -----------------
//                 Container(
//                   padding: const EdgeInsets.only(top: 20,left: 20,right: 20,bottom: 0),
//                   margin: const EdgeInsets.all(
//                     17
//                   ), // space from above container
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(20),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black12,
//                         blurRadius: 10,
//                         offset: Offset(0, 5),
//                       ),
//                     ],
//                   ),
//                   child: Column(
//                     children: [
//                       CustomTextField(
//                         controller: TextEditingController(),
//                         label: 'Email Address',
//                         hintText: 'you@company.com',
//                         prefixIcon: Icon(Icons.email_outlined),
//                       ),
//                       CustomTextField(
//                         controller: TextEditingController(),
//                         label: 'Password',
//                         hintText: 'Enter your password',
//                         prefixIcon: Icon(Icons.lock_rounded,color: Color.fromRGBO(10, 10, 10, 0.5),),
//                         suffixIcon: Icon(Icons.remove_red_eye,color: Color.fromRGBO(10, 10, 10, 0.5),),
//                       ),
//                       const SizedBox(height: 2),
//
//                       // Remember Me & Forgot Password
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceAround,
//                         children: [
//                           Row(
//                             children: [
//                               // Checkbox(value: true, onChanged: (value) {}),
//                               const Text('Remember Me'),
//                             ],
//                           ),
//                           SizedBox(width: 10,),
//                           TextButton(
//                             onPressed: () {},
//                             child: const Text('Forgot Password?'),
//                           ),
//                         ],
//                       ),
//                       const SizedBox(height: 20),
//
//                       Container(
//                         width: double.infinity,
//                         decoration: BoxDecoration(
//                           gradient: LinearGradient(
//                             colors: [
//                               Color.fromRGBO(79, 57, 246, 1),
//                               Color.fromRGBO(152, 16, 250, 1),
//                             ],
//                             begin: Alignment.topLeft,
//                             end: Alignment.bottomRight,
//                           ),
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                         child: ElevatedButton(
//                           onPressed: () {},
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor:
//                                 Colors.transparent, // VERY IMPORTANT
//                             shadowColor: Colors.transparent, // remove shadow
//                             padding: const EdgeInsets.symmetric(vertical: 15),
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(10),
//                             ),
//                           ),
//                           child: const Text(
//                             'Sign In',
//                             style: TextStyle(fontSize: 16, color: Colors.white),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 20),
//
//                       // OR Divider
//                       Row(
//                         children: [
//                           Expanded(child: Divider(thickness: 1)),
//                           const Padding(
//                             padding: EdgeInsets.symmetric(horizontal: 8),
//                             child: Text('or continue with',style: TextStyle(color:Color.fromRGBO(10, 10, 10, 0.5), ),),
//                           ),
//                           Expanded(child: Divider(thickness: 1)),
//                         ],
//                       ),
//                       const SizedBox(height: 12),
//
//                       // Social Login Buttons
//                       Row(
//                         children: [
//                           Expanded(
//                             child: TextButton.icon(
//                               onPressed: () {},
//                               icon: Image.asset(
//                                 'assets/images/img_2.png',
//                                 height: 30,
//                               ),
//                               label: const Text(''),
//                             ),
//                           ),
//                           const SizedBox(width: 10),
//                           Expanded(
//                             child: TextButton.icon(
//                               onPressed: () {},
//                               icon: Image.asset(
//                                 'assets/images/img_3.png',
//                                 height: 50,
//                                 width: 100,
//                               ),
//                               label: const Text(''),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//                 // ----------------- END LOGIN FORM -----------------
//                 // SizedBox(height: 15),
//                 Text(
//                   "Don't have an account? Sign up for free",
//                   textAlign: TextAlign.center,
//                   style: TextStyle(
//                     fontSize: 14,
//                     height: 2,
//                     fontWeight: FontWeight.w400,
//                     color: Color.fromRGBO(74, 85, 101, 1),
//                   ),
//                 ),
//                 RichText(text: TextSpan()),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:practice_app/main_screen.dart';
import 'package:practice_app/Widgets/CustomTextField.dart';
import 'package:practice_app/workspace.dart';
import 'package:practice_app/Models/workspace_model.dart';
class LoginPage extends StatefulWidget {
  final Workspace workspace;

  const LoginPage({super.key,this.workspace});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool isLoading = false;

  Future<void> loginUser() async {
    setState(() => isLoading = true);

    const url = "https://zemoworks.com/api/auth/login/";

    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "username": emailController.text.trim(),
          "password": passwordController.text.trim(),
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200) {
        final access = data["access"];
        final refresh = data["refresh"];

        // save tokens
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString("access", access);
        await prefs.setString("refresh", refresh);

        if (!mounted) return;

        // go to next screen (replace with your Home/Projects page)
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_)  =>  MainScreen(workspace: widget.workspace)), // replace later
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(data["detail"] ?? "Login failed")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }

    setState(() => isLoading = false);
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 70),
            Image.asset('assets/images/img.png', width: 95, height: 95),

            const Text(
              'Welcome Back',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            // EMAIL
            CustomTextField(
              controller: emailController,
              label: 'Email Address',
              hintText: 'you@company.com',
              prefixIcon: const Icon(Icons.email_outlined),
            ),

            // PASSWORD
            CustomTextField(
              controller: passwordController,
              label: 'Password',
              hintText: 'Enter your password',
              prefixIcon: const Icon(Icons.lock),
              suffixIcon: const Icon(Icons.remove_red_eye),
            ),

            const SizedBox(height: 20),

            // LOGIN BUTTON
            Container(
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF4F39F6), Color(0xFF9810FA)],
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: ElevatedButton(
                onPressed: isLoading ? null : loginUser,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                ),
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                  "Sign In",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}