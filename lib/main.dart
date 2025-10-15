
import 'package:flutter/material.dart';
import 'package:basic_project/login_Page.dart';
import 'package:basic_project/register.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    initialRoute: 'login',
    routes: {
      'login':(context)=>MyLogin(),
      'register':(context)=>MyRegister(),
    },
  ));
}
