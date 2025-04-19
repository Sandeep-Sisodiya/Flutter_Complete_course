import 'package:flutter/material.dart';
import 'package:ss_flutter/36_splash_screen.dart';
import 'package:ss_flutter/36_ss_introPage.dart';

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
      home: SplashScreen(),
    );
  }
}

class MyHomePage1 extends StatefulWidget{
  var nameFromIntroPage;

  MyHomePage1(this.nameFromIntroPage);    // this is the main syntax to transfer the datefrom one page to another
  @override
  State<StatefulWidget> createState() => MyHomeState();
}

class MyHomeState extends State<MyHomePage1>{


  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(
        title: Text('Classico'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Welcome, ${widget.nameFromIntroPage}",style: TextStyle(fontSize: 34,color: Colors.red),),
            Container(
              width: 250,
              height: 50,
              color: Colors.pink,
              child: Center(child: Text("Hello!",style: TextStyle(fontSize: 34,fontWeight: FontWeight.bold,color: Colors.white),)),
            ),
          ],
        ),
      ),
    );
  }
}


