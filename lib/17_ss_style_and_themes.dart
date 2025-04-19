import 'package:flutter/material.dart';
import 'package:ss_flutter/17a_ss_style_and_theme.dart';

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
        primarySwatch: Colors.blue,
        textTheme: TextTheme(
          displayLarge: TextStyle(fontSize: 21,fontWeight: FontWeight.bold),
          titleMedium: TextStyle(fontSize: 11,fontWeight: FontWeight.w500,fontStyle: FontStyle.italic),
        )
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
        backgroundColor: Colors.blue,

        title: Text('Hello'),
      ),
      body: Column(
        children: [
          Text('Hello World1',style: Theme.of(context).textTheme.displayLarge!.copyWith(color: Colors.orange),),
          Text('Hello World2',style: Theme.of(context).textTheme.titleMedium!.copyWith(color: Colors.purple),),
          Text('Hello World3',style: Theme.of(context).textTheme.displayLarge!.copyWith(color: Colors.lightGreen),),
          Text('Hello World4',style: mTextStyle11(textColor: Colors.blue),),
        ],
      ),
    );
  }
}

















