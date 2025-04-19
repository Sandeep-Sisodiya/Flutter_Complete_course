// to overlap

import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.red,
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
        title: Text('Stack Widget'),
      ),
      body: Stack(
        children: [
          Container(
            width: 195,
            height: 195,
            color: Colors.green,
          ),
          Positioned(
            top: 20,
            left: 20,
            child: Container(
              width: 150,
              height: 150,
              color: Colors.white,
            ),
          ),
          Positioned(
            top: 45,
            left: 45,
            child: Container(
              width: 100,
              height: 100,
              color: Colors.orange,
            ),
          )
        ],
      )
    );
  }
}




