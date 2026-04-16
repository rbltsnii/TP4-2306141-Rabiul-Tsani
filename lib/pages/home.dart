import 'package:flutter/material.dart';
import 'package:flutter_application_p4/widgets/chip_widgets.dart';
import 'package:flutter_application_p4/widgets/header_widgets.dart';
import 'package:flutter_application_p4/widgets/quest_widgets.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Adventure Guild",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 242, 238, 237),
          ),
        ),
        backgroundColor: Colors.purpleAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            const HeaderWidget(name: "Biull", role: "Archer", level: 10, rank: "SS"),
            Row(
              children: const [
                ChipWidget(label: "HP: 100", backgroundColor: Colors.red, icon: Icons.favorite),
                SizedBox(width: 8),
                ChipWidget(label: "ATK: 85", backgroundColor: Colors.yellow, icon: Icons.whatshot),
                SizedBox(width: 8),
                ChipWidget(label: "DEF: 80", backgroundColor: Colors.green, icon: Icons.shield),
              ],
            ),
            const Text(
              "Quests",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            const SizedBox(height: 8),
            const QuestWidget(),
          ],
        ),
      ),
    );
  }
}
