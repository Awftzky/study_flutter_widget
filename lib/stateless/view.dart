import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(AppView());
}

class AppView extends StatelessWidget {
  final List<Color> myColor = [Colors.lime , Colors.lightBlue , Colors.greenAccent , Colors.tealAccent];
  final List<Widget> myList = [
  Container(
  height: 300,
  width: 300,
  color: Colors.red,
  ),

  Container(
  height: 300,
  width: 300,
  color: Colors.blueAccent,
  ),

  Container(
  height: 300 ,
  width: 300,
  color: Colors.pinkAccent,
  ),

  Container(
  height: 300,
  width: 300,
  color: Colors.amber,
    )
  ];

   AppView({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false  ,
      home: Scaffold(
        appBar: AppBar(
          title: Text('List View' , style: TextStyle(
            color: Colors.red ,
            decorationThickness: 2
          ),),
        ),

        body: ListView.separated(
          itemCount: myColor.length ,
          separatorBuilder: (context, index) => Divider( height: 5 , color: Colors.white) ,
              // Container(
              // height: 10 ,
              // color: Colors.white
          itemBuilder: (context , index ) {
            return Container(
                height: 300,
                width: 300,
                color: myColor[index]
              );
            },
          ),
        )
    );
  }
}
