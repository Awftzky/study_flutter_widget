import 'package:faker/faker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(Ext());
}

class Ext extends StatelessWidget {
  var faker = new Faker();
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          centerTitle: true ,
          title: Text('Extract Widget'),
        ),

        body: ListView.builder(
          itemCount: 20,
          itemBuilder: (context, index) {
          return MyUser(
              imageURL : 'https://picsum.photos/id/$index/200/300' ,
              title: faker.person.name(), subtitle: faker.lorem.sentence()
          );
          },

          // children: [
          //   MyUser(imageURL : 'https://picsum.photos/id/870/200/300' ,
          //     title: 'Aufa Azzaky Arief', subtitle: 'Junior Mobile Developer',),
          //   MyUser(imageURL : 'https://picsum.photos/id/600/200/300' ,
          //     title: 'Jhon Doe', subtitle: 'Fullstack web Developer',),
          //   MyUser(imageURL : 'https://picsum.photos/id/900/200/300' ,
          //     title: 'Clem', subtitle: 'Senior Software Engineer',),
          //   MyUser(imageURL : 'https://picsum.photos/id/900/200/300' ,
          //     title: faker.person.name() , subtitle: faker.lorem.sentence() ,),
          // ],
        )
      ),
    );
  }
}

class MyUser extends StatelessWidget {
  final String? imageURL;
  final String? title;
  final String? subtitle;

  const MyUser({ 
    super.key,
    this.imageURL, // Default image dari assets
    this.title, // Tandai sebagai required
    this.subtitle, // Tandai sebagai required
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundImage: NetworkImage(imageURL?? ""),
      ),
      title: Text(title?? ""),
      subtitle: Text(subtitle?? ""),
      trailing: Text('HIRE ME!'),
      contentPadding: EdgeInsets.symmetric(vertical: 8 , horizontal: 30),

    );
  }
}
