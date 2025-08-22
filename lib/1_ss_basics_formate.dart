import 'package:flutter/material.dart';

void main(){  // This is the entry section of the Futter app
  runApp(FlutterApp()); // Here runApp launches the app and we start the app with FlutterApp();
}

class FlutterApp extends StatelessWidget {
  @override
  Widget build(BuildContext){
    return MaterialApp(
      title: "Flutter App",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
          primarySwatch: Colors.blue
      ),
      home: DashBoardScreen(),
    );
  }
}

class DashBoardScreen extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard"),
        //backgroundColor: Colors.orange,
      ),
      body: Container(
        color: Colors.blue.shade50,
      ),
    );
  }
}