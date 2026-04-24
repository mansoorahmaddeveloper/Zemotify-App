import 'package:flutter/material.dart';
import 'package:practice_app/main_screen.dart';
// import 'package:practice_app/workspace.dart';
import 'package:practice_app/Models/workspace_model.dart';
import 'package:practice_app/workspace.dart';
import 'package:practice_app/login_page.dart';

void main(){
  runApp(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        home: LoginPage(),
      ),
  );
}