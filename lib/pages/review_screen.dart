import 'package:flutter/material.dart';
import 'package:qr_code_generator/widget_support.dart';

class ReviewScreen extends StatefulWidget {
  const ReviewScreen({super.key});

  @override
  State<ReviewScreen> createState() => _ReviewScreenState();
}

class _ReviewScreenState extends State<ReviewScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        child: Center(child: Text("Reviews",style: AppWidget.headLinetextstyle(25.0),)),
      ),
    );
  }
}