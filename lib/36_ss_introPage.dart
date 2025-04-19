import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ss_flutter/33_ss_stateful_widgets.dart';
import 'package:ss_flutter/36_ss_switch_screen.dart';

class IntroPage extends StatelessWidget {

  var nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Intro'),
      ),
      body: Center(
        child: Container(
          width: 300,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Welcome',
                style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold),
              ),
              SizedBox(
                height: 11,
              ),

              TextField(
                controller: nameController,
              ),

              ElevatedButton(
                  onPressed: () {
                    //Inside this, we have to write the code of switching the screen from this page to the other page

                    Navigator.push(context,MaterialPageRoute(builder: (context) => MyHomePage1(nameController.text.toString())));

                  },
                  child: Text('Next'))
            ],
          ),
        ),
      ),
    );
  }
}
