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
      home: MyHomePage(),
    );
  }
}

//Shortcut to create StatefulWidget
//double tap on statefulwidget then press on show content action
class MyHomePage extends StatefulWidget{
  // If we we have only one return type state
  @override
  State<StatefulWidget> createState() => MyHomeState();
  // OR
  //   MyHomeState createState() => MyHomeState();

  //otherwise
  // @override
  // State<StatefulWidget> createState() {
  //   return MyHomeState();
  // }

}

class MyHomeState extends State<MyHomePage>{
  var count = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Stateful'),
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Count: $count',style: TextStyle(fontSize: 34),),
            ElevatedButton(onPressed: (){
              setState(() {   //this is very imp, this  will call the setstate function again and again
                count++;
                print(count);
              });
            }, child: Text('Increament Count')),
            ElevatedButton(onPressed: (){
              setState(() {
                count=0;
                print(count);
              });
            }, child: Text('Reset'))
          ],
        ),
      ),
    );
  }
}


