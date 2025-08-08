import 'dart:math';
import 'package:flutter/material.dart';

void main(){
  runApp(Grids());
}

class Grids extends StatelessWidget {
  Grids({super.key});

  final List<Container> myListz = List.generate(
      5,
          (index) {
        return Container(
          color: Color.fromARGB(255, Random().nextInt(256), Random().nextInt(256), Random().nextInt(256)),
        );
      });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
          appBar: AppBar(
            centerTitle: true,
            title: Text('Grid'),
          ),
          body: GridView(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 20,
              mainAxisSpacing: 20,
            ),
            children: myListz ,
          )
      ),
    );
  }
}