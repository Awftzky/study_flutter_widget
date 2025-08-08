import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(Tile());
}

class Tile extends StatelessWidget {
  const Tile({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          centerTitle: true ,
          title: Text('LIST TILE'),
        ),
        body: ListView.separated(
          itemCount: 4,
          itemBuilder: (context, index) {

            return ListTile(
              contentPadding: EdgeInsets.all(10), // PADDING
              title: Text('Aufa Azzaky' , maxLines: 2 , overflow: TextOverflow.ellipsis,),
              subtitle: Text('Junior Mobile Developer'),
              leading: CircleAvatar(),
              trailing:  Text('HIRE'),
              tileColor: Color(0xFFF0F8FF ),
            );  
          },

          separatorBuilder: (context, index) {
            return Divider(
              height: 2,
              color: Colors.black ,
            );
          },
          // children: [
          //   ListTile(
          //     title: Text('Aufa Azzaky'),
          //     subtitle: Text('Junior Mobile Developer'),
          //     leading: CircleAvatar(),
          //     trailing:  Text('HIRE'),
          //   ),
          //   ListTile(),
          //   ListTile()
          // ],
        ),
      )
    );
  }
}
