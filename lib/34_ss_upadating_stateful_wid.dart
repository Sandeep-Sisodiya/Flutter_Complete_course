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

class MyHomePage extends StatefulWidget{
  @override
  State<StatefulWidget> createState() => MyHomeState();

}

class MyHomeState extends State<MyHomePage>{
  var no1Controller = TextEditingController();
  var no2Coltroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Basic Calculations'),
      ),
      body: Container(
        color: Colors.blue.shade100,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextField(
                  keyboardType: TextInputType.number,
                  controller: no1Controller,
                ),
                TextField(
                  keyboardType: TextInputType.number,
                  controller: no2Coltroller,
                ),
                Padding(
                  padding: const EdgeInsets.all(21.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton(onPressed: (){
                        var no1 = int.parse(no1Controller.text.toString());
                        var no2 = int.parse(no2Coltroller.text.toString());

                        var sum = no1+no2;
                      }, child: Text('Add')),
                      ElevatedButton(onPressed: (){}, child: Text('Sub')),
                      ElevatedButton(onPressed: (){}, child: Text('Mult')),
                      ElevatedButton(onPressed: (){}, child: Text('Div')),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(21.0),
                  child: Text('Result',style: TextStyle(fontSize: 25,color: Colors.redAccent),),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}


