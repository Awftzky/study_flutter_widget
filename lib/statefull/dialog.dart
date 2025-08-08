import 'package:flutter/material.dart';

void main(){
  runApp(RunDialog());
}

class RunDialog extends StatelessWidget {
  const RunDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  String data = 'Belum ada input';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Dialog'),
      ),

      body: Center(
        child: Text('$data' , style: TextStyle(fontSize: 40),),
      ),

      // ACTION DIBAWAH
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) {
              return AlertDialog(
                title: Text('Add Data?'),
                content: Text('Are you sure you want to add new data?'),
                actions: [

                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      setState(() {
                        data = 'Belum ada Input';
                      });
                    },
                    child: Text('No'),
                  ),

                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      setState(() {
                        data = 'data baru';
                      });
                    },
                    child: Text('Yes'),
                  ),
                ],
              );
            },
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}