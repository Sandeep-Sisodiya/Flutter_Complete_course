import 'package:flutter/material.dart';

void main(){  // This is the entry section of the Flutter app
  runApp(FlutterApp()); // runApp launches the app and starts with FlutterApp widget
}

class FlutterApp extends StatelessWidget {
  const FlutterApp({super.key});
  @override
  Widget build(BuildContext){   // build method describes the UI of this widget
    return MaterialApp(         // MaterialApp is the root widget that sets app design & navigation
      title: "Flutter App",
      debugShowCheckedModeBanner: false, // removes debug banner from top right
      theme: ThemeData(        // defines overall app theme
          primarySwatch: Colors.blue
      ),
      home: DashBoardScreen(), // first screen that appears when app opens
    );
  }
}

class DashBoardScreen extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return Scaffold(          // Scaffold provides basic app layout structure
      appBar: AppBar(
        title: Text("Dashboard"), // title shown in the top app bar
        //backgroundColor: Colors.orange,
      ),
      body: Container(        // body is the main screen area
        color: Colors.blue.shade50, // background color of screen
      ),
    );
  }
}