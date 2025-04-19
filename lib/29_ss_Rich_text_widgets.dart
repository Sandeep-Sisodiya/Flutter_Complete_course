// alt+enter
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
        primarySwatch: Colors.pink,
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
        title: Text('Title'),
      ),
      body: Center(
        child: RichText(
          text: TextSpan(
            style: TextStyle(color: Colors.grey,fontSize: 16), // default text style
            children: <TextSpan>[
              TextSpan(text: 'Hello '),
              TextSpan(text: 'world',style: TextStyle(fontSize: 25,color: Colors.blue,fontWeight: FontWeight.bold)),
              TextSpan(text: 'Welcome to '),
              TextSpan(text: 'flutter', style: TextStyle(fontWeight: FontWeight.bold,fontSize: 32,color: Colors.orangeAccent,fontStyle: FontStyle.italic))
            ]
          ),
        ),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}















