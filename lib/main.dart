import 'package:flutter/material.dart';
import 'package:qr_code_generator/pages/dashboard_screen.dart';
import 'package:qr_code_generator/pages/login_page.dart';
import 'package:qr_code_generator/pages/qr_code_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: LoginPage(),
    );
  }
}

