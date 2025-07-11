import 'package:flutter/material.dart';
import 'package:qr_code_generator/widget_support.dart';
import 'package:qr_flutter/qr_flutter.dart';

class QrCodeScreen extends StatefulWidget {
  const QrCodeScreen({super.key});

  @override
  State<QrCodeScreen> createState() => _QrCodeScreenState();
}

class _QrCodeScreenState extends State<QrCodeScreen> {
  TextEditingController storeNameController = TextEditingController();
  Color selectedColor = Colors.blue;
  String qrData = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 100,
        leading: CircleAvatar(
          backgroundColor: Colors.blueAccent,
          child: Icon(Icons.qr_code, color: Colors.white),
        ),

        title: Text("Generate Review QR"),
        actions: [
          GestureDetector(
            onTap: (){

            },
            child: Icon(Icons.notifications_none)),
          SizedBox(width: 10.0),
          Padding(
            padding: const EdgeInsets.only(right: 20.0),
            child: GestureDetector(
              onTap: (){
                
              },
              child: CircleAvatar(
                backgroundColor: Colors.blueAccent,
                child: Icon(Icons.person, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: EdgeInsets.all(16),
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        "QR Code Settins",
                        style: AppWidget.headLinetextstyle(20.0),
                      ),
                    ],
                  ),
                  SizedBox(height: 20.0),
                  Padding(
                    padding: const EdgeInsets.only(left: 10.0, bottom: 10.0),

                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text("Store Name"),
                    ),
                  ),
                  TextField(
                    controller: storeNameController,
                    decoration: InputDecoration(
                      hintText: "My Awesome Store",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                  ),
                  SizedBox(height: 15.0),
                  Padding(
                    padding: const EdgeInsets.only(left: 10.0, bottom: 10.0),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text("QR Type"),
                    ),
                  ),
                  TextField(
                    decoration: InputDecoration(
                      suffixIcon: GestureDetector(
                        onTap: () {
                          //Navigator.push(context, MaterialPageRoute(builder: builder))
                        },
                        child: Icon(Icons.keyboard_arrow_down_sharp),
                      ),
                      hintText: "Review Collection",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                    ),
                  ),
                  SizedBox(height: 15.0),
                  Padding(
                    padding: const EdgeInsets.only(left: 10.0, bottom: 10.0),
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Text("QR Color"),
                    ),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [
                      buildColorCircle(Colors.blue),
                      buildColorCircle(Colors.black),
                      buildColorCircle(Colors.green),
                      buildColorCircle(Colors.purple),
                      buildColorCircle(Colors.red),
                      buildColorCircle(Colors.yellow),
                      buildColorCircle(Colors.blueGrey),
                    ],
                  ),
                  SizedBox(height: 20.0),
                  Container(
                    width: 350,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        setState(() {
                          qrData = storeNameController.text.isEmpty 
                        ? "My Awesome Store"
                        : storeNameController.text;
                        });
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                      ),
                      child: Text("Generate QR Code"),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.all(16),
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Your QR Code",
                        style: AppWidget.headLinetextstyle(20.0),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 80.0),
                        child: Text(
                          qrData.isNotEmpty ?
                          "Generated just now" : "",
                          style: TextStyle(color: Colors.blue),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16.0,),
                  if(qrData.isNotEmpty)
                  QrImageView(
                    data: qrData,
                    version: QrVersions.auto,
                    size: 300,
                    eyeStyle: QrEyeStyle(
                      eyeShape: QrEyeShape.square,
                      color: selectedColor
                    ),
                    dataModuleStyle: QrDataModuleStyle(
                      dataModuleShape: QrDataModuleShape.square,
                      color: selectedColor
                    ),
                    )


                  
                  
                ],
              ),
              
            ),
          ],
        ),
      ),
    );
  }

 
  Widget buildColorCircle(Color color) {
    bool isSelected = selectedColor == color;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedColor = color;
        });
      },
      child: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
          border: Border.all(
            color: isSelected ? Colors.black : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
            ),
        ),
      ),
    );
  }
}
