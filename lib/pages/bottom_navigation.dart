import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:flutter/material.dart';
import 'package:qr_code_generator/pages/dashboard_screen.dart';
import 'package:qr_code_generator/pages/qr_code_screen.dart';
import 'package:qr_code_generator/pages/review_screen.dart';
import 'package:qr_code_generator/pages/settings.dart';

class BottomNavigation extends StatefulWidget {
  const BottomNavigation({super.key});

  @override
  State<BottomNavigation> createState() => _BottoState();
}

class _BottoState extends State<BottomNavigation> {
  late DashboardScreen dashboardScreen;
  late QrCodeScreen qrCodeScreen;
  late ReviewScreen reviewScreen;
  late Settings settings;

  late List<Widget> pages;

  int currentTabIdex = 0;

  @override
  void initState(){
    dashboardScreen = DashboardScreen();
    qrCodeScreen = QrCodeScreen();
    reviewScreen = ReviewScreen();
    settings = Settings();

    pages = [dashboardScreen,qrCodeScreen,reviewScreen,settings];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: CurvedNavigationBar(
        height: 70,
        backgroundColor: Colors.white,
        color: Colors.grey,
        animationDuration: Duration(microseconds: 500),
        onTap: (int index){
          setState(() {
            currentTabIdex = index;
          });
        },
        
        items: [
          Icon(Icons.pie_chart,color: Colors.white,size: 30.0,),
          Icon(Icons.qr_code,color: Colors.white,size: 30.0,),
          Icon(Icons.chat_bubble_outline,color: Colors.white,size: 30.0,),
          Icon(Icons.settings,color: Colors.white,size: 30.0,),

        ]
        ),
        body: pages[currentTabIdex],
    );
  }
}