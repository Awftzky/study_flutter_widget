import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(ApplicationBars());
}

class ApplicationBars extends StatelessWidget {
  const ApplicationBars({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false ,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Color(0xFFFFCCBC),

          leading: Container(
            width: 50,
            height: 50,
            color: Colors.green,
          ),
          leadingWidth: 100,
          // CircleAvatar(backgroundImage: AssetImage('images/Photos.jpg')),
          
          title: Container(
            height: 50,
            width: 50,
            color: Colors.blueAccent,
          ),
          centerTitle: true,
          // titleSpacing: 20,
          // Text('APP BAR'),

          actions: [
            Padding(padding:
                EdgeInsets.only(right: 30  ),
            child: Icon(
                Icons.shopping_cart,
              size: 30
            )
            )
          ],
          
          bottom: PreferredSize(preferredSize: Size.fromHeight(200), child: Container(
            height: 100,
            width: 100,
            color: Colors.black12 ,
          )),

          flexibleSpace: Container(
            width: 20,
            height: 20,
            color: Colors.red,
          ),
        ),
      ),
    );
  }
}
