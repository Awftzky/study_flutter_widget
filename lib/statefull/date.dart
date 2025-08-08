import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void main(){
  runApp(date());
}

class date extends StatelessWidget {
  const date({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.greenAccent,
          title: Text('DATE FORMAT' , style: TextStyle(color: Colors.purple , fontSize: 25),),
        ),
        body: Center(
          child: Text(DateFormat.EEEE().format(DateTime.now()) , style: TextStyle(fontSize: 25),),
        ),
      ),
    );
  }
}
