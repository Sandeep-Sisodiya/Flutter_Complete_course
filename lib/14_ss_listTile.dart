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
        return ListTile(
          leading: Text('${index+1}'),
          title: Text(arrNames[index]),
          subtitle: Text('Numbers'),
          trailing: Icon(Icons.add),
        );
      },

        itemCount: arrNames.length,
        reverse: false,
        scrollDirection: Axis.vertical,
        separatorBuilder: (context,index){       // must learn
          return Divider(height: 20,thickness: 4,);
        },
      ),
    );
  }
}
