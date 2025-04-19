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
var emailText = TextEditingController();
var passText = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 15),
            child: IconButton(
                onPressed: () {}, icon: Icon(Icons.login)),
          ),
        ],
        title: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text('Login Page',
          style: TextStyle(fontFamily: 'FontMain',fontSize: 24),
          ),
        ),
        backgroundColor: Colors.red.shade900,
      ),
      body: Center(child: Container
        (
          width: 300,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.red.shade900,
                    boxShadow: [BoxShadow(blurRadius: 20, color: Colors.red.shade900, spreadRadius: 8)]
                ),
                child: CircleAvatar(
                  backgroundImage: AssetImage('assets/images/boy.png'),
                  radius: 50,
                ),
              ),
              Container(
                height: 50,
              ),
              TextField(
                controller: emailText,
              //  enabled: false,//this is to be used when disabled radius is to be used
                decoration: InputDecoration(
                  hintText: 'Enter Email',
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(11),
                    borderSide: BorderSide(
                      color: Colors.red.shade900,
                      width: 2,
                    )
                  ),
                  enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(11),
                        borderSide: BorderSide(
                          color: Colors.black54,
                          width: 2,
                        )
                    ),
                  disabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(11),
                      borderSide: BorderSide(
                        color: Colors.black54,
                        width: 2,
                      )
                  ),
                  //suffixText: 'Username',
                  suffixIcon: IconButton(
                    icon: Icon(Icons.remove_red_eye_outlined,color: Colors.red.shade900,),
                    onPressed: (){},
                  ),
                  prefixIcon: Icon(Icons.email_outlined,color: Colors.red.shade900,),
                ),
              ),
              Container(height: 11,),
              TextField(
                controller: passText,
                obscureText: true,
                //obscuringCharacter: '*',
                decoration: InputDecoration(
                  hintText: 'Enter Passward',
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(11),
                      borderSide: BorderSide(
                        color: Colors.red.shade900,
                        width: 2,
                      )
                    ),
                  enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(11),
                      borderSide: BorderSide(
                        color: Colors.black54,
                        width: 2,
                      )
                  ),
                  prefixIcon: Icon(Icons.vpn_key_outlined,color: Colors.red.shade900,),
                ),
              ),
              Container(
                height: 15,
              ),
              ElevatedButton(onPressed:(){
                 String uEmail =  emailText.text.toString();
                 String uPass = passText.text;
                 print('Email: $uEmail, Pass: $uPass');
                 },
                  child: Text('Login'),
                style: ButtonStyle(backgroundColor: MaterialStateProperty.all(Colors.red.shade900)),
              )

            ],
          ))), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}


