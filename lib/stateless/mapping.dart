import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(Maps());
}

class Maps extends StatelessWidget {
  final List<Map<String , dynamic>> MyList = [
    {
          'Name' : 'Aufa Azzaky',
          'Age' : '19',
          'Fav Color' : ['Biru' , 'Putih' , 'Merah' , 'Hijau' , 'Kuning']
  },
    {
      'Name' : 'Clem',
      'Age' : '2',
      'Fav Color' : ['Biru Muda' , 'Hitam' , 'Natural Titanium']
    }
];


  Maps({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          centerTitle: true ,
          backgroundColor: Colors.lightBlueAccent,
          title: Text('"ID APPS"' , style: TextStyle(fontSize: 30 , color: Colors.white)),
        ),
        body: ListView(
          children : MyList.map((data) {
            List myFavColor = data['Fav Color'];
            return Card(
              margin: EdgeInsets.all(30),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                Container(
                  padding: EdgeInsets.all(20),
                  child: Row(
                    spacing: 20,
                    children: [
                      CircleAvatar(),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start ,
                        children: [
                          Text('Name : ${data['Name']}'),
                          Text('Age : ${data['Age']}'),
                        ],
                      )
                    ],
                  ),
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: myFavColor.map((color) {
                      return Container(
                        child: Text(color),
                        color: Colors.lightBlueAccent,
                        margin: EdgeInsets.symmetric(vertical: 20 , horizontal: 20),
                        padding: EdgeInsets.all(20),
                      );
                    }).toList(),
                  ),
                )
              ],
            ),);
          },).toList(),
        )
      ),
    );
  }
}
