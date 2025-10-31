import 'package:flutter/material.dart';
import 'package:qr_code_generator/pages/bottom_navigation.dart';
import 'package:qr_code_generator/pages/login_page.dart';
import 'package:qr_code_generator/widget_support.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.only(top: 100.0),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Image.asset("images/logo.png"),
                  SizedBox(height: 10.0),
                  Text(
                    "ShopReviews Pro",
                    style: AppWidget.headLinetextstyle(20.0),
                  ),
                  SizedBox(height: 5.0),
                  Text(
                    "Collect & analyze customer feedback",
                    style: AppWidget.normalTextstyle(10),
                  ),
                  SizedBox(height: 30.0),
                  Container(
                    margin: EdgeInsets.only(left: 30.0, right: 30.0),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(35, 179, 178, 187),
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                    child: Center(
                      child: TextField(
                        textAlign: TextAlign.center,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Enter First Name",
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 15.0),
                  Container(
                    margin: EdgeInsets.only(left: 30.0, right: 30.0),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(35, 179, 178, 187),
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                    child: Center(
                      child: TextField(
                        textAlign: TextAlign.center,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Enter Email",
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 15.0),
                  Container(
                    margin: EdgeInsets.only(left: 30.0, right: 30.0),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(35, 179, 178, 187),
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                    child: Center(
                      child: TextField(
                        textAlign: TextAlign.center,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          prefixText: "  +91",
                          hintText: "Enter Phone Number ",
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 15.0),
                  Container(
                    margin: EdgeInsets.only(left: 30.0, right: 30.0),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(35, 179, 178, 187),
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                    child: Center(
                      child: TextField(
                        textAlign: TextAlign.center,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Password",
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 15.0),
                  Container(
                    margin: EdgeInsets.only(left: 30.0, right: 30.0),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(35, 179, 178, 187),
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                    child: Center(
                      child: TextField(
                        textAlign: TextAlign.center,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Re-Enter Password",
                        ),
                      ),
                    ),
                  ),
                 SizedBox(height: 15.0),
                  
                  
                  Container(
                    width: 350,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context)=> BottomNavigation()));
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                      ),
                      child: Text("Sign Up"),
                    ),
                  ),
                
                  SizedBox(height: 40.0),
                  Container(
                    width: double.infinity,
                    height: 60,
                    child: Center(
                      child: Text(
                        "---------------- or continue with ----------------",
                      ),
                    ),
                  ),
                  SizedBox(height: 10.0),
                  Container(
                    width: 100,
                    height: 50,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(35, 179, 178, 187),
                      borderRadius: BorderRadius.circular(10.0)
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureDetector(
                          onTap: (){

                          },
                          child: Image.asset(
                            "images/google-color.png",
                            height: 30,
                            width: 40,
                          
                            ),
                        ),
                        GestureDetector(
                          onTap: (){
                            
                          },
                          child: Image.asset(
                            "images/google-brand-color.png",
                            height: 40,
                            width: 40,
                            ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 30.0,),
                  Container(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Already have an account?"),
                        GestureDetector(
                          onTap: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginPage()));
                          },
                          child: Text("LogIn",))
                      ],
                    ),
                  ),
                  SizedBox(height: 10.0,),
                  Text("By logging in,you agree to our Terms and Privacy policy")
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}