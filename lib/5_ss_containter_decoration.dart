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
        primarySwatch: Colors.blueGrey,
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
        title: Text('Container Decoration'),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        //color: Colors.blue.shade50,
        child: Center(
          child: Container(
            width: 150,
            height: 150,
            child: Center(child: Text('S-S', style: TextStyle(fontSize: 35,color: Colors.white),)),
            //color: Colors.blueGrey,
            decoration: BoxDecoration(
                color: Colors.blueGrey,
                //borderRadius: BorderRadius.only(topLeft: Radius.circular(21),bottomRight: Radius.circular(21))
                borderRadius: BorderRadius.circular(21),
                border: Border.all(
                  width: 4,
                  color: Colors.black54,
                ),
                boxShadow: [
                  BoxShadow(
                    blurRadius: 51,
                    spreadRadius: 21,
                    color: Colors.grey,
                  ),
                ],
             // shape: BoxShape.circle //same work as border radius
            ),
          ),
        ),
      ),
    );
  }
}
