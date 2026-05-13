import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:practice_app/Widgets/CustomTextField.dart';
import 'package:practice_app/workspace.dart';
import 'package:provider/provider.dart';
import 'providers/auth_provider.dart';
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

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

        final prefs = await SharedPreferences.getInstance();

        await prefs.setString("access", access);
        await prefs.setString("refresh", refresh);

        final userResponse = await http.get(
          Uri.parse("https://zemoworks.com/api/auth/me/"),
          headers: {
            "Content-Type": "application/json",
            "Authorization": "Bearer $access",
          },
        );

        final userData = jsonDecode(userResponse.body);

        await prefs.setInt("userId", userData["id"]);
        await prefs.setString("username", userData["username"]);
        await prefs.setString("email", userData["email"]);

        /// ✅ FIXED PROVIDER USAGE
        Provider.of<AuthProvider>(context, listen: false).login(
          user: userData,
          token: access,
        );
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => Page2()),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(data["detail"] ?? "Login failed")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: $e")));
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
        child: Container(
          // width: double.infinity,
          // height: double.infinity,
          color: Colors.white,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const SizedBox(height: 65),
                Image.asset('assets/images/img.png', width: 95, height: 95),
                const Text(
                  'Welcome Back',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF101828),
                  ),
                ),
                const SizedBox(height: 5),
                const Text(
                  'Sign in to your task management workspace',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    height: 2,
                    fontWeight: FontWeight.w400,
                    color: Color.fromRGBO(74, 85, 101, 1),
                  ),
                ),

                // ----------------- LOGIN FORM -----------------
                Container(
                  padding: const EdgeInsets.only(top: 20, left: 20, right: 20, bottom: 0,),
                  margin: const EdgeInsets.only(top: 17,left: 17,right: 17,bottom: 6), // space from above container
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Color(0xFFE5E7EB)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 10,
                        offset: Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    children: [
                      CustomTextField(
                        controller: emailController,
                        label: 'Email Address',
                        hintText: 'you@company.com',
                        prefixIcon: Icon(
                          Icons.email_outlined,
                          color: Color(0xff99A1AF),
                        ),
                      ),
                      CustomTextField(
                        controller: passwordController,
                        label: 'Password',
                        hintText: 'Enter your password     ',
                        prefixIcon: Icon(
                          Icons.lock_rounded,
                          color: Color(0xff99A1AF),
                        ),
                        suffixIcon: Icon(
                          Icons.remove_red_eye,
                          color: Color(0xff99A1AF),
                        ),
                      ),
        
                      // Remember Me & Forgot Password
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Row(
                            children: [
                              // Checkbox(value: true, onChanged: (value) {}),
                              const Text('Remember Me'),
                            ],
                          ),
                          SizedBox(width: 10),
                          TextButton(
                            onPressed: () {},
                            style: TextButton.styleFrom(foregroundColor: Color(0xFF4F39F6) ),
                            child: const Text('Forgot Password?'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
        
                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Color.fromRGBO(79, 57, 246, 1),
                              Color.fromRGBO(152, 16, 250, 1),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: ElevatedButton(
                          onPressed: isLoading ? null : loginUser,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.transparent, // VERY IMPORTANT
                            shadowColor: Colors.transparent, // remove shadow
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: isLoading
                              ? const CircularProgressIndicator(
                                  color: Colors.white,
                                )
                              : const Text(
                                  'Sign In',
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                        ),
                      ),
                      const SizedBox(height: 16),
        
                      // OR Divider
                      Row(
                        children: [
                          Expanded(child: Divider(thickness: 1)),
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 8),
                            child: Text(
                              'Or continue with',
                              style: TextStyle(
                                color: Color.fromRGBO(10, 10, 10, 0.5),
                              ),
                            ),
                          ),
                          Expanded(child: Divider(thickness: 1)),
                        ],
                      ),
                      const SizedBox(height: 10),
        
                      // Social Login Buttons
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(11),
                              border: Border.all(color: Color(0xFFD1D5DC)),
                            ),
                              child: TextButton.icon(
                                onPressed: () {},
                                icon: SvgPicture.asset('assets/svg/google.svg'),
                                label: const Text('Google'),
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(11),
                                border: Border.all(color: Color(0xFFD1D5DC)),
                              ),
        
                              child: TextButton.icon(
                                onPressed: () {},
                                icon: SvgPicture.asset('assets/svg/microsoft.svg'),
                                label: const Text('Microsoft'),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 16,)
                    ],
                  ),
                ),
                // ----------------- END LOGIN FORM -----------------
                // SizedBox(height: 5,),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: "Don't have an account?",
                            style: TextStyle(
                              fontSize: 15,
                            )
                        ),
                        TextSpan(
                          text: " Sign up for free",
                            style: TextStyle(
                                color: Color(0xFF4F39F6),
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                            )
                        ),
                      ],
                    )
                  ),
              ],
            ),
        ),
      ),
    );
  }
}

