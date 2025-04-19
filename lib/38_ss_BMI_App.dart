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
        primarySwatch: Colors.indigo,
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
  var wtController = TextEditingController();
  var ftController = TextEditingController();
  var inController = TextEditingController();
  var result ="";
  var bgColor = Colors.indigo.shade200;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.ac_unit_outlined),
            SizedBox(width: 10,),
            Text('yourBMI'),
            SizedBox(width: 10,),
            Icon(Icons.ac_unit_outlined),
          ],
        ),
      ),
      body: Container(
        color: bgColor,
        child: Center(
          child: Container(
            width: 300,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('< BMI >',style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w700
                ),),
                SizedBox(height: 21,),
                TextField(
                  controller: wtController,
                  decoration: InputDecoration(
                    label: Text('Enter your Weight(in KGs)'),
                    prefixIcon: Icon(Icons.line_weight)
                  ),
                  keyboardType: TextInputType.number,
                ),
                SizedBox(height: 11,),
                TextField(
                  controller: ftController,
                  decoration: InputDecoration(
                      label: Text('Enter your Height(in feets)'),
                      prefixIcon: Icon(Icons.height)
                  ),
                  keyboardType: TextInputType.number,
                ),
                SizedBox(height: 11,),
                TextField(
                  controller: inController,
                  decoration: InputDecoration(
                      label: Text('Enter your Height(in inches)'),
                      prefixIcon: Icon(Icons.height)
                  ),
                  keyboardType: TextInputType.number,
                ),
                SizedBox(height: 16,),

                ElevatedButton(onPressed: (){

                  var wt = wtController.text.toString();
                  var ft = ftController.text.toString();
                  var inch = inController.text.toString();

                  if(wt!="" && ft!="" && inch!=""){
                    //Bmi Calculation
                    var iWt = int.parse(wt);  //here iWT means integer weight
                    var ift = int.parse(ft);
                    var iInch = int.parse(inch);

                    var tInch = (ift*12) + iInch;  //total inches
                    var tcm = tInch*2.54;  //total cm
                    var tm = tcm/100;  //tatal meter

                    var bmi = iWt/(tm*tm);

                    var msg = "";


                    if(bmi>25){
                      msg = "You are OverWeight!!";
                      bgColor = Colors.orange.shade200;
                    }
                    else if(bmi<18){
                      msg = "You are UnderWeight!!";
                      bgColor = Colors.red.shade200;
                    }
                    else{
                      msg = "You are Healthy";
                      bgColor = Colors.green.shade200;
                    }

                    setState(() {
                      result = "\n$msg \n\nYour BMI is: ${bmi.toStringAsFixed(4)}";  //imp
                    });

                  }
                  else{
                    setState(() {
                      result = "Please fill all the required data!!";
                    });
                  }

                }, child: Text('Calculate')),
                SizedBox(height: 11,),
                Text(result,style: TextStyle(fontSize: 19),),

              ],
            ),
          ),
        ),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}


