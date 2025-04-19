import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.grey,
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Text Widgets'),
      ),
      body: Center(
        child: Text('Hello World', style: TextStyle(
          fontSize: 25,
          //color: Colors.lightBlue,
          fontWeight: FontWeight.w800, //for the range or thickness
          backgroundColor: Colors.grey,
        ),),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}




