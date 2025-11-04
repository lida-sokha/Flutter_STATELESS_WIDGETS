import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.grey,
        body: Padding(
          padding: EdgeInsetsGeometry.only(top:40, bottom: 40),
          child: Column(
            children: [
              HobbiesCards(
                hobbies: "Travelling",
                color: Colors.green,
                icon: Icons.search_rounded,
              ),
              HobbiesCards(
                hobbies: "Skating",
                color: Colors.blueGrey,
                icon: Icons.skateboarding,
              ),
              HobbiesCards(hobbies: "Skydriving", icon: Icons.sports_hockey),
            ],
          ),
        ),
      ),
    ),
  );
}

class HobbiesCards extends StatelessWidget {
  final String hobbies;
  final Color color;
  final IconData icon;
  HobbiesCards({
    super.key,
    required this.hobbies,
    this.color = Colors.blue,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 10,left: 40, right: 40),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(20),
              child: Icon(icon, color: Colors.white, size: 24),
            ),
            Text(
              hobbies,
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                decoration: TextDecoration.none,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
