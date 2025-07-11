import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:qr_code_generator/widget_support.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 100,
        leading: Padding(
          padding: const EdgeInsets.only(left: 10.0),
          child: CircleAvatar(
            backgroundColor: Colors.blueAccent,
            child: Icon(Icons.store),
          ),
        ),
        title: Text("Review Dashboard"),
        actions: [
          GestureDetector(
            onTap: (){

            },
            child: Icon(Icons.notifications)),
          SizedBox(width: 10.0),
          Padding(
            padding: const EdgeInsets.only(right: 10.0),
            child: GestureDetector(
              onTap: (){

              },
              child: CircleAvatar(child: Icon(Icons.person))),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                    height: 120,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.0),
                      color: const Color.fromARGB(31, 194, 177, 177),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 12.0, left: 16.0),
                          child: Text(
                            "Total QR Scans",
                            style: AppWidget.normalTextstyle(15.0),
                          ),
                        ),
                        SizedBox(height: 8),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16.0,
                            vertical: 8.0,
                          ),
                          child: Row(
                            
                            children: [
                              Text(
                                "1234",
                                style: AppWidget.headLinetextstyle(18.0),
                              ),
                              Spacer(),
                              Icon(
                                Icons.qr_code,
                                size: 32,
                                color: Colors.blueAccent,
                              ),
                              
                              
                            ],
                          ),
                        ),
                        Row(
                          
                          children: [
                            Icon(Icons.arrow_upward,color: Colors.green,size: 20,),
                            
                            Text("8.2% vs last Week"),
                          ],
                          
                        )
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 15.0),
                Expanded(
                  child: Container(
                    height: 120,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10.0),
                      color: const Color.fromARGB(31, 194, 177, 177),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 16.0, top: 12.0),
                          child: Text(
                            "Total Reviews",
                            style: AppWidget.normalTextstyle(15.0),
                          ),
                        ),
                        SizedBox(height: 8),
                        Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.0,
                            vertical: 8.0,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("432",style: AppWidget.headLinetextstyle(20.0),),
                              Icon(Icons.chat_bubble_rounded),
                            ],
                          ),
                          ),
                          Row(
                          
                          children: [
                            Icon(Icons.arrow_upward,color: Colors.green,size: 20,),
                            
                            Text("12.2% vs last Week"),
                          ],
                          
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Container(
              margin: EdgeInsets.only(top: 16.0),
              padding: EdgeInsets.all(10.0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12.0),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Container(
                height: 400,
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Rating Breakdown",
                          style: AppWidget.headLinetextstyle(20.0),
                        ),
                        Text(
                          "Last 30 days",
                          style: AppWidget.normalTextstyle(15.0),
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 120,
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(31, 194, 177, 177),
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(10.0),
                                  child: Row(
                                    children: [
                                      Icon(Icons.star,color: Colors.amber,),
                                      Spacer(),
                                      Text("5"),
                                      Icon(Icons.star,),
                                      
                                    ],
                                  ),
                                ),
                                Text("287 Reviews",style: AppWidget.headLinetextstyle(18.0),),
                                SizedBox(height: 5.0,),
                                Text("66.4 % of total",style: AppWidget.headLinetextstyle(15.0)),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width: 15.0),
                        Expanded(
                          child: Container(
                            height: 120,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12.0),
                              color: const Color.fromARGB(31, 194, 177, 177),
                            ),
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(10.0),
                                  child: Row(
                                    children: [
                                      Icon(Icons.star_half,),
                                      Spacer(),
                                      Text("1-4"),
                                      Icon(Icons.star,),
                                      
                                    ],
                                  ),
                                ),
                                Text("145 Reviews",style: AppWidget.headLinetextstyle(18.0)),
                                SizedBox(height: 5.0,),
                                Text("33.6 % of total",style: AppWidget.headLinetextstyle(15.0)),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 30.0),
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 12.0, right: 12.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Recent Reviews",
                        style: AppWidget.headLinetextstyle(20.0),
                      ),
                      GestureDetector(
                        onTap: (){
                          
                        },
                        child: Text("View All", style: TextStyle(color: Colors.blue))),
                    ],
                  ),
                ),
                SizedBox(height: 20.0),
                Container(
                  padding: EdgeInsets.all(16.0),
                  margin: EdgeInsets.all(10.0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Icon(Icons.star, color: Colors.amber),
                          Icon(Icons.star, color: Colors.amber),
                          Icon(Icons.star, color: Colors.amber),
                          Icon(Icons.star, color: Colors.amber),
                          Icon(Icons.star, color: Colors.amber),
                          Spacer(),
                          Text("2 hours ago"),
                        ],
                      ),
                      SizedBox(height: 15.0),
                      Text(
                        "Great service and product quality! The staff was very helpful and knowledgeable. will definitely come back.",
                        style: AppWidget.normalTextstyle(17.0),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
