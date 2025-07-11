import 'package:flutter/material.dart';
import 'package:qr_code_generator/pages/bottom_navigation.dart';
import 'package:qr_code_generator/pages/signup_page.dart';
import 'package:qr_code_generator/widget_support.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {

 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.only(top: 150.0),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Image.asset("images/logo.png",
                  ),
                  SizedBox(height: 20.0),
                  Text(
                    "ShopReviews Pro",
                    style: AppWidget.headLinetextstyle(20.0),
                  ),
                  SizedBox(height: 5.0),
                  Text(
                    "Collect & analyze customer feedback",
                    style: AppWidget.normalTextstyle(12.0),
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
                          hintText: "Phone Number or Email",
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
                  SizedBox(height: 30.0),
                  Container(
                    width: 350,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>BottomNavigation()));
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                      ),
                      child: Text("Login ->"),
                    ),
                  ),
                  SizedBox(height: 30.0),
                  Center(
                    child: GestureDetector(
                      onTap: (){
                        //Navigator.push()
                      },
                      child: Text(
                        "Forgot Password",
                        style: TextStyle(color: Colors.blue),
                      ),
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
                        Text("Don't have an account?"),
                        GestureDetector(
                          onTap: (){
                            Navigator.push(context, MaterialPageRoute(builder: (context)=>SignupPage()));
                          },
                          child: Text("Sign Up"))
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
