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
        title: Text('SizedBox'),
      ),
      body:
          // Center(
          //   child: ConstrainedBox(
          //     constraints: BoxConstraints(
          //       maxWidth: 300,
          //       maxHeight: 60,
          //       minWidth: 200,
          //       minHeight: 40
          //   ),
          Center(
            child: SizedBox.square(
              dimension: 100,
        // width: 200,
        // height: 34,
        child: ElevatedButton(
            onPressed: () {},
            child: Text('Click'),
        ),
      ),
          ),
      // ),
      // ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
