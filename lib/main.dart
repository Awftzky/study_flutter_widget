import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main(){
runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // Code Anti DEBUG
      debugShowCheckedModeBanner: false,
      home: Scaffold(

        backgroundColor: Color(0xFFF0F8FF), // Scaffold
        // backgroundColor: Colors.green,

        appBar: AppBar(title: Text('MyApplication ')),
          body: Center (
            child: Text('Hello Zakyy!' ,
              // maxLines: 2 ,
              // overflow: TextOverflow.ellipsis ,
            textAlign: TextAlign.left,
              style: TextStyle( // Widget Style text
                color: Colors.pink,
                fontSize: 40 ,
                  fontWeight: FontWeight.bold ,
                letterSpacing: 2 ,
                  decoration: TextDecoration.underline ,
                  decorationColor: Colors.redAccent ,
                  decorationThickness: 2
                   // fontFamily: 'InterLight',
              ),
            ),
        ),
      ),
    );
  }
}
