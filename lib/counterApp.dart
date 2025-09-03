import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class counterApp extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _counterAppState();
  }
}

//ui and logic

class _counterAppState extends State<counterApp> {
  var counterNumber = 0;

  void Increase(){
    setState(() {
      counterNumber++;
    });
  }
  void Decrease(){
    setState(() {
      counterNumber--;
    });

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Counter App")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              counterNumber.toString(),
              style: TextStyle(fontSize: 60, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {Increase();},
              child: Text("Increase Button",style: TextStyle(color: Colors.white),),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.green[900]),
            ),
            SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {Decrease();},
              child: Text("Decrease Button", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold,),),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            ),
          ],
        ),
      ),
    );
  }
}
