import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:flutter/cupertino.dart';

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
    var time = DateTime.now();  //this will call exact date and time
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red.shade900,
        title: Text('Date & Time'),
      ),
      body: Center(
        child: Container(
          width: 200,
          height: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              //Text('Current Time: ${time.hour}:${time.minute}:${time.second}',style: TextStyle(fontSize: 25),),
              Text('Current Time: \n ${DateFormat('yMMMd').format(time)}',style: TextStyle(fontSize: 25),),
              //Text('Current Month: ${time.month}',style: TextStyle(fontSize: 25),),
              //Text('Current weekday: ${time.weekday}',style: TextStyle(fontSize: 25),),
              ElevatedButton(onPressed: (){
                setState(() {

                });
              }, child: Text('Current Time'),
              style: ButtonStyle(backgroundColor: MaterialStatePropertyAll(Colors.red.shade900))
              )
            ],
          ),
        ),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}


