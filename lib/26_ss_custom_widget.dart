import 'package:flutter/material.dart';
import 'package:ss_flutter/17a_ss_style_and_theme.dart';
import 'package:ss_flutter/widgets/rounded_button.dart';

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
        title: Text('Hello'),
      ),
      body: Container(
        width: 100,
        child: RoundedButton(
          //inside this press ctrl+space bar to know what function you have provided
          btnName: 'Login',
          icon: Icon(Icons.lock),
          callback: () {
            print('Loged in!!');
          },
          textStyle: mTextStyle21(),
        ),
      ),
    );
  }
}
