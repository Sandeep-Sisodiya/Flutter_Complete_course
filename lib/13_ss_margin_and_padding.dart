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
        title: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text('DASHBOARD'),
        ),
      ),
      body: Container(
          margin: EdgeInsets.all(11),
          color: Colors.blueGrey,
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text('Hello World',style: TextStyle(fontSize: 25,color: Colors.white),),
          )),




      // Padding(
      //   padding: const EdgeInsets.only(top: 11,left: 11),
      //   child: Text('Hello World', style: TextStyle(fontSize: 25),),
      // ),



      // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}


