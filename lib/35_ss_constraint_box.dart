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
        title: Text('Hello'),
      ),
      body: ConstrainedBox(   //only have one child
        constraints: BoxConstraints(
          maxWidth: 200,
          //we can also use minimum width
          maxHeight: 100,
        ),
          child: Text('Hello World is one thing which we write again and again and agin and agin',style: TextStyle(
              fontSize: 21),
          overflow: TextOverflow.fade,
          )), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}


