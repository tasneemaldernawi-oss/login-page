import 'package:flutter/material.dart';
import 'package:statless/pages/login_page.dart';



void main() {
  runApp(MaterialApp(
    initialRoute: '/',
    routes: {
      '/':(context) => const Login(),
      
    },
  ));
}
