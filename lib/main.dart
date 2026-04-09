import 'package:flutter/material.dart';
import 'package:flutter_application_p4/widgets/chip_widgets.dart';
import 'package:flutter_application_p4/widgets/header_widgets.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Adventure Guild',
      home: Scaffold(
        appBar: AppBar(
          title: Text(
            "Adventure Guild",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: const Color.fromARGB(255, 242, 238, 237),
            ),
          ),
          backgroundColor: Colors.purpleAccent,
        ),
        body: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              HeaderWidget(name: "Biull", role: "Archer", level: 10),
              Row(children: [
                ChipWidget(label: "HP: 100", backgroundColor: Colors.red, icon: Icons.favorite),
                SizedBox(width: 8,),
                ChipWidget(label: "ATK: 85", backgroundColor: Colors.yellow, icon: Icons.whatshot),
                SizedBox(width: 8,), 
                ChipWidget(label: "DEF: 80", backgroundColor: Colors.green, icon: Icons.shield),
              ],)
            ],
          ),
          ),
      ),
    );
  }
}