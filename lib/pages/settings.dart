import 'package:flutter/material.dart';
import 'package:qr_code_generator/widget_support.dart';

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        child: Center(child: Text("Settings",style: AppWidget.headLinetextstyle(25.0),)),
      ),
    );
  }
}