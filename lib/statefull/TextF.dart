import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(FieldFeature());
}

class FieldFeature extends StatefulWidget {
  const FieldFeature({super.key});

  @override
  State<FieldFeature> createState() => _FieldFeatureState();
}

class _FieldFeatureState extends State<FieldFeature> {

  final TextEditingController MyController = TextEditingController();
  String hasil = 'INPUT';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("This is TextField"),
        ),
        body: Column(
          children: [
            // INPUT USERNAME
            Padding(
              padding: const EdgeInsets.all(20),
              child: TextField(
                enableInteractiveSelection: true,
                decoration: InputDecoration(
                  icon: Icon(Icons.account_circle_rounded),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(5)),
                  ),
                  labelText: 'Username',
                  hintText: 'Masukkan nama pengguna',
                ),
              ),
            ),

            // INPUT PASSWORD
            Padding(
              padding: const EdgeInsets.all(20),
              child: TextField(
                enableInteractiveSelection: true,
                obscureText: true,
                decoration: InputDecoration(
                  icon: Icon(Icons.lock),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(5)),
                  ),
                  labelText: 'Password',
                  hintText: 'Masukkan kata sandi',
                ),
              ),
            ),

            // INPUT TANGGAL
            Padding(
              padding: const EdgeInsets.all(20),
              child: TextField(
                enableInteractiveSelection: true,
                keyboardType: TextInputType.datetime,
                decoration: InputDecoration(
                  icon: Icon(Icons.calendar_month),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(5)),
                    borderSide: BorderSide(
                      color: Colors.lightBlueAccent
                    )
                  ),
                  focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(5)),
                      borderSide: BorderSide(
                          color: Colors.lightBlueAccent
                      )
                  ),
                  labelText: 'Tanggal Lahir',
                  hintText: 'dd/mm/yyyy',
                ),
              ),
            ),

            Column(
              children: [
                Padding(
                    padding: const EdgeInsets.all(20),
                  child: TextField(
                    controller: MyController ,
                    onSubmitted: (value) {
                      setState(() {
                        hasil = value;
                      });
                    },
                  ),
                ),
                Text(hasil)
              ],
            )
          ],
        ),
      ),
    );
  }
}