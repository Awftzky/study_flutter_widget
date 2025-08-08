import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:study/statefull/bars.dart';
import 'package:study/stateless/picts.dart';
import 'package:study/stateless/tile.dart';

void main() {
  runApp(const barz());
}

class barz extends StatelessWidget {
  const barz({super.key});

  @override
  Widget build(BuildContext context) {
    // Memberikan padding pada setiap ikon
    List<Tab> myTab = [
      Tab(
        icon: Padding(
          padding: EdgeInsets.only(bottom: 15.0), // Padding di bagian bawah ikon
          child: Icon(Icons.account_circle_rounded, color: Colors.white, size: 50),
        ),
      ),
      Tab(
        icon: Padding(
          padding: EdgeInsets.only(bottom: 15.0), // Padding di bagian bawah ikon
          child: Icon(Icons.account_circle_rounded, color: Colors.white, size: 50),
        ),
      ),
      Tab(
        icon: Padding(
          padding: EdgeInsets.only(bottom: 15.0), // Padding di bagian bawah ikon
          child: Icon(Icons.account_circle_rounded, color: Colors.white, size: 50),
        ),
      )
    ];

    return MaterialApp(
      home: DefaultTabController(
        initialIndex: 1,
        length: myTab.length,
        child: Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            title: Text(
              'App Barz',
              style: TextStyle(fontSize: 30, color: Colors.white),
            ),
            centerTitle: true,
            backgroundColor: Colors.blue,

            bottom: TabBar(
              indicatorColor: Colors.black,
              indicatorWeight: 7,
              tabs: myTab,
            ),
          ),

          body: TabBarView(
            children: [
              Center(
                child: Text(
                  'Ini Konten Tab 1',
                  style: TextStyle(fontSize: 24),
                ),
              ),
              Tile(),
              picture()
            ],
          ),
        ),
      ),
    );
  }
}