import 'package:flutter/material.dart';
import 'dart:math';

class Rolldice extends StatefulWidget {
  const Rolldice({super.key});

  @override
  State<Rolldice> createState() => _RolldiceState();
}

class _RolldiceState extends State<Rolldice> {
  var activeimages = 1;

  diceroll() {
    setState(() {
      activeimages = Random().nextInt(6) + 1;
    });
  }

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
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Center(
              child: Image(
                height: 259,

                // width: 290,
                image: AssetImage("assets/dice$activeimages.png"),
              ),
            ),
            SizedBox(height: 20),
            TextButton(
              onPressed: diceroll,
              child: Center(
                child: Text(
                  "Rice Dice ",
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
