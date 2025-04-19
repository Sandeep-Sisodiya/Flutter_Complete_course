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

    var arrColors = [Colors.amber,
      Colors.orange,
      Colors.grey,
      Colors.blue,
      Colors.pink,
      Colors.green,
      Colors.purpleAccent,
      Colors.brown,];

    return Scaffold(
      appBar: AppBar(
        title: Text('ViewGrid Widgets'),
        backgroundColor: Colors.red.shade900,
      ),
      body: Column(
        children: [
          Container(
            height: 200,
            child: GridView.count(crossAxisCount: 4,
            crossAxisSpacing: 11,
            mainAxisSpacing: 11,
            children: [
              Container(color: arrColors[0]),
              Container(color: arrColors[1]),
              Container(color: arrColors[2]),
              Container(color: arrColors[3]),
              Container(color: arrColors[4]),
              Container(color: arrColors[5]),
              Container(color: arrColors[6]),
              Container(color: arrColors[7]),
              ],
            ),
          ),

          Container(
            height: 100,
          ),
             Container(
               height: 200,
               child: GridView.extent(maxCrossAxisExtent: 50,
            mainAxisSpacing: 11,
            crossAxisSpacing: 11,
            children: [
                Container(color: arrColors[0]),
                Container(color: arrColors[1]),
                Container(color: arrColors[2]),
                Container(color: arrColors[3]),
                Container(color: arrColors[4]),
                Container(color: arrColors[5]),
                Container(color: arrColors[6]),
                Container(color: arrColors[7]),
            ],
            ),
             ),
            ],
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}


