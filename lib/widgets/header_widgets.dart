import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';


class HeaderWidget extends StatelessWidget {
  final String name;
  final String role;
  final int level;
  final String rank;
  const HeaderWidget({super.key, required this.name, required this.role, required this.level, required this.rank });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [const Color.fromARGB(255, 26, 11, 193), const Color.fromARGB(255, 215, 54, 75)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight
        ),
        borderRadius: BorderRadius.circular(16)
      ),
      padding: EdgeInsets.all(20),
      child: Row(
        children: [
          Stack(
            children: [
              CircleAvatar(
                radius: 40,
                backgroundImage: NetworkImage("https://picsum.photos/id/1/200/300"),
              ),
              Positioned(
                //right: 2,
                bottom: 0,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(999),
                    color: Colors.black,
                  ),
                  child: Text("$level",
                  style: TextStyle(
                    color: Colors.amberAccent,
                    fontSize: 15,
                    fontWeight: FontWeight.bold
                  ),
                  ),
                ),
              )
            ],
          ),
          SizedBox(width: 12,),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 16
                ),),
               Text(role,
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 16
                ),),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: Colors.blue.withAlpha(32),
              borderRadius: BorderRadius.circular(4)
            ),
            child: Text(
              rank,
              style: GoogleFonts.bubblegumSans(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: Colors.blue
              ),
            )
          )
        ],
      ),
    );
  }
}