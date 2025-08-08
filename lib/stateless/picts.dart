import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(picture());
}

class picture extends StatelessWidget {
  const picture({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false ,
      home: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text('PICTURE'),
        ),
        body: Center(
          child:

          Container(
            width: 300,
            height: 500,
            color: Colors.black12,
            child: Image.asset("images/Photos.jpg" , fit: BoxFit.cover),
              // child: Image(image: NetworkImage('https://picsum.photos/id/1/300/500')),
            ),
          ),
        ),
    );
  }
}

