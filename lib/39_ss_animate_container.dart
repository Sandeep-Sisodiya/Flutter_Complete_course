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
        primarySwatch: Colors.indigo,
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
  var _width = 200.0;
  var _height = 100.0;
   bool flag = true;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Title'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
                width: _width,
                height: _height,
                color: Colors.blueGrey,
                curve: Curves.bounceIn,
                duration: Duration(seconds: 2),),
            ElevatedButton(onPressed: (){
              setState(() {
                if(flag){
                  _width = 100;
                  _height = 200;
                  flag = false;
                }
                else{
                  _width = 200;
                  _height = 100;
                  flag = true;
                }
              });
            }, child: Text('Animate'))

          ],
        ),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}


