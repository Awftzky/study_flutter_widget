import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(UIDesign());
}

class UIDesign extends StatefulWidget {

  UIDesign({super.key});

  @override
  State<UIDesign> createState() => _UIDesignState();
}

class _UIDesignState extends State<UIDesign> {
  int counter = 1;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          centerTitle: true ,
          title: Text('APP INCREMENT'),
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly ,
          children: [
            Text(counter.toString() , style: TextStyle(fontSize: 20 + double.parse(counter.toString()))),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly ,
              children: [

                ElevatedButton(onPressed: () {
                  setState(() {
                    counter += 1;
                  });
                  print('Counter : $counter');

                }, child: Icon(Icons.add)),

                ElevatedButton(onPressed: () {
                  if (counter > 1 ) {
                    setState(() {
                      counter -= 1;
                    });
                    print('Counter : $counter');
                  }
                }, child: Icon(Icons.remove))
              ]
            )
          ],
        ),
      ),
    );
  }
}


