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
    return Scaffold(
      backgroundColor: Colors.red.shade50,
      appBar: AppBar(
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: IconButton(
                onPressed: () {}, icon: Icon(Icons.account_circle_rounded)),
          ),
        ],
        backgroundColor: Colors.red.shade900,
        title: Padding(
          padding: const EdgeInsets.all(11.0),
          child: Text(
            'My Profile',
            style: TextStyle(fontSize: 24, fontFamily: 'FontMain'),
          ),
        ),
      ),
      body: Container(
        width: double.infinity,
        //height: 282,
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 16, bottom: 11),
                child: Card(
                    color: Colors.red.shade200,
                    shadowColor: Colors.red,
                    elevation: 5,
                    child: Text(
                      ' My Profile Picture ',
                      style: TextStyle(fontSize: 18, color: Colors.black),
                    )),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Container(
                        width: 150,
                        height: 150,
                        child: Card(
                            shadowColor: Colors.red.shade900,
                            elevation: 20,
                            child: Image.asset('assets/images/aditya.jpeg')),
                      ),
                      Text(
                        ' Aditya Sisodiya ',
                        style: TextStyle(fontSize: 18, fontFamily: 'FontMain2'),
                      ),
                    ],
                  ),
                  Container(
                      width: 50,
                      height: 50,
                      child: Image.asset('assets/images/arroww.png')),
                  Column(
                    children: [
                      Container(
                        width: 150,
                        height: 150,
                        child: Card(
                            shadowColor: Colors.red.shade900,
                            elevation: 20,
                            child: Image.asset(
                                'assets/images/aditya_avatar.jpeg')),
                      ),
                      Text(
                        ' My Avatar ',
                        style: TextStyle(fontSize: 18, fontFamily: 'FontMain2'),
                      ),
                    ],
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  child: Text(
                    'Visual Details',
                  ),
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: Colors.black),
                    ),
                  ),
                ),
              ),
              Divider(
                color: Colors.red,
                thickness: 2,
              ),
              Row(
                children: [
                  Container(
                    child: Padding(
                      padding:
                          const EdgeInsets.only(top: 10, bottom: 8, left: 15),
                      child: Card(
                        color: Colors.red.shade200,
                        shadowColor: Colors.red,
                        elevation: 5,
                        child: Icon(Icons.info_outline_rounded,
                            color: Colors.black, size: 21),
                      ),
                    ),
                  ),
                  Container(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 10, bottom: 8),
                      child: Card(
                          color: Colors.red.shade200,
                          shadowColor: Colors.red,
                          elevation: 5,
                          child: Text(
                            ' About :- ',
                            style: TextStyle(fontSize: 18, color: Colors.black),
                          )),
                    ),
                  )
                ],
              ),
              Divider(
                color: Colors.black54,
              ),
              Column(
                children: [
                  Container(
                    width: double.infinity,
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 8, right: 5),
                          child: Icon(Icons.arrow_right_sharp,
                              color: Colors.red.shade900, size: 29),
                        ),
                        Text(
                            'As You can see my name above its Aditya Sisodiya.'),
                      ],
                    ),
                  ),
                  Divider(
                    color: Colors.black54,
                  ),
                  Container(
                    width: double.infinity,
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 8, right: 5),
                          child: Icon(Icons.arrow_right_sharp,
                              color: Colors.red.shade900, size: 29),
                        ),
                        Text(
                            'Above pic of mine is clicked when I visited the\nwonderful religious temple named PREM MANDIR !'),
                      ],
                    ),
                  ),
                  Divider(
                    color: Colors.black54,
                  ),
                  Container(
                    width: double.infinity,
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 8, right: 5),
                          child: Icon(Icons.arrow_right_sharp,
                              color: Colors.red.shade900, size: 29),
                        ),
                        Text('I do not have any words to say about myself!'),
                      ],
                    ),
                  ),
                  Divider(
                    color: Colors.black54,
                  ),
                  Container(
                    width: double.infinity,
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 8, right: 5),
                          child: Icon(Icons.arrow_right_sharp,
                              color: Colors.red.shade900, size: 29),
                        ),
                        Text(
                            'But still I would tell you something about myself'),
                      ],
                    ),
                  ),
                  Divider(
                    color: Colors.black54,
                  ),
                  Container(
                    width: double.infinity,
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 8, right: 5),
                          child: Icon(Icons.arrow_right_sharp,
                              color: Colors.red.shade900, size: 29),
                        ),
                        Text(
                            'First thing is "my name" which ia have told you up!'),
                      ],
                    ),
                  ),
                  Divider(
                    color: Colors.black54,
                  ),
                  Container(
                    width: double.infinity,
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 8, right: 5),
                          child: Icon(Icons.arrow_right_sharp,
                              color: Colors.red.shade900, size: 29),
                        ),
                        Text(
                            'And second would be my sirname which I also already\nwrote above.'),
                      ],
                    ),
                  ),
                  Divider(
                    color: Colors.black54,
                  ),
                  Container(
                    width: double.infinity,
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 8, right: 5),
                          child: Icon(Icons.arrow_right_sharp,
                              color: Colors.red.shade900, size: 29),
                        ),
                        Text(
                            'So till this point I have told you my name and sirname'),
                      ],
                    ),
                  ),
                  Divider(
                    color: Colors.black54,
                  ),
                  Container(
                    width: double.infinity,
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 8, right: 5),
                          child: Icon(Icons.arrow_right_sharp,
                              color: Colors.red.shade900, size: 29),
                        ),
                        Text(
                            'And now I am thinking what should I tell you next.'),
                      ],
                    ),
                  ),
                  Divider(
                    color: Colors.black54,
                  ),
                  Container(
                    width: double.infinity,
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 8, right: 5),
                          child: Icon(Icons.arrow_right_sharp,
                              color: Colors.red.shade900, size: 29),
                        ),
                        Text(
                            'I have thought that What would I tell you about myself.'),
                      ],
                    ),
                  ),
                  Divider(
                    color: Colors.black54,
                  ),
                  Container(
                    width: double.infinity,
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 8, right: 5),
                          child: Icon(Icons.arrow_right_sharp,
                              color: Colors.red.shade900, size: 29),
                        ),
                        Text('So What I thought is about my middlename.'),
                      ],
                    ),
                  ),
                  Divider(
                    color: Colors.black54,
                  ),
                  Container(
                    width: double.infinity,
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 8, right: 5),
                          child: Icon(Icons.arrow_right_sharp,
                              color: Colors.red.shade900, size: 29),
                        ),
                        Text('Generally I do not use any middlename.'),
                      ],
                    ),
                  ),
                  Divider(
                    color: Colors.black54,
                  ),
                  Container(
                    width: double.infinity,
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 8, right: 5),
                          child: Icon(Icons.arrow_right_sharp,
                              color: Colors.red.shade900, size: 29),
                        ),
                        Text('I think I have told you so much about myself'),
                      ],
                    ),
                  ),
                  Divider(
                    color: Colors.black54,
                  ),
                  Container(
                    height: 40,
                  ),
                  Container(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          child: Text('Was this helpful?'),
                          decoration: BoxDecoration(
                            border: Border(
                              bottom: BorderSide(color: Colors.black),
                            ),
                          ),
                        ),
                        Container(width: 25),
                        ElevatedButton(
                          onPressed: () {},
                          child: Text('Yes'),
                          style: ButtonStyle(
                              backgroundColor: MaterialStatePropertyAll(
                                  Colors.red.shade900)),
                        ),
                        Container(width: 15),
                        ElevatedButton(
                          onPressed: () {},
                          child: Text('No'),
                          style: ButtonStyle(
                              backgroundColor: MaterialStatePropertyAll(
                                  Colors.red.shade900)),
                        ),
                        Container(height: 100)
                      ],
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
