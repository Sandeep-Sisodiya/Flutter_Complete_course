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

    var arrNames = ['Raman','Ramanujan','rajesh','james','Ram','Shyam','Prem','shiri','hype'];   //imp

    return Scaffold(
      appBar: AppBar(
        title: Text('Listview'),//in listview scroll is already enabled
      ),
      body: ListView.separated(itemBuilder:(context, index) {   //first import builder widgets, then for context and index press ctrl+space the select accordingly
        return Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(arrNames[index],style: TextStyle(fontSize: 21,fontWeight: FontWeight.w500),),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(arrNames[index],style: TextStyle(fontSize: 11,fontWeight: FontWeight.w500),),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(arrNames[index],style: TextStyle(fontSize: 21,fontWeight: FontWeight.w500),),
            ),
          ],
        );
      },

        itemCount: arrNames.length,
        reverse: false,
        scrollDirection: Axis.vertical,
        separatorBuilder: (context,index){       // must learn
        return Divider(height: 100,thickness: 4,);
        },
      ),
    );
  }
}









/*
ListView.builder
ListView.builder(itemBuilder: (context, index) {   //first import builder widgets, then for context and index press ctrl+space the select accordingly
return Text(arrNames[index],style: TextStyle(fontSize: 21,fontWeight: FontWeight.w500),);
},
itemCount: arrNames.length,
itemExtent: 100,
reverse: false,
scrollDirection: Axis.vertical,
),
*/



/*     ListView
Center(
        child: ListView(
          scrollDirection: Axis.vertical,   //important
          reverse: true,   //imp
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('One',style: TextStyle(fontSize: 21,fontWeight: FontWeight.w500),),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('Two',style: TextStyle(fontSize: 21,fontWeight: FontWeight.w500),),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('Three',style: TextStyle(fontSize: 21,fontWeight: FontWeight.w500),),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('Four',style: TextStyle(fontSize: 21,fontWeight: FontWeight.w500),),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text('Five',style: TextStyle(fontSize: 21,fontWeight: FontWeight.w500),),
            ),
          ],
        ),
      ), */// This trailing comma makes auto-formatting nicer for build methods.

