import 'package:flutter/material.dart';

class Challenge extends StatefulWidget {
  const Challenge({super.key});

  @override
  State<Challenge> createState() => _ChallengeState();
}

class _ChallengeState extends State<Challenge> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              const Color.fromARGB(255, 32, 1, 37),
              const Color.fromARGB(255, 62, 1, 73),
            ],
          ),
        ),
        child: Column(
          children: [
            Column(
              children: [Text("?", style: TextStyle(color: Colors.white))],
            ),
          ],
        ),
      ),
    );
  }
}
