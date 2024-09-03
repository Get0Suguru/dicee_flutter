import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      home: Scaffold(
          backgroundColor: Colors.purple,
          appBar: AppBar(
            title: Text('Dicee'),
            backgroundColor: Colors.purple,
          ),
          body: dicePage()),
    ),
  );
}

class dicePage extends StatefulWidget {
  const dicePage({Key? key}) : super(key: key);

  @override
  State<dicePage> createState() => _dicePageState();
}

class _dicePageState extends State<dicePage> {
  int dice1 = 1, dice2 = 1;
void changeDiceFace() {
  setState(() {
    dice2 = Random().nextInt(6) + 1;
    dice1 = Random().nextInt(6) + 1;
  });
}
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        children: [
          Expanded(
            child: TextButton(
                onPressed: () {
                 changeDiceFace();
                },
                child: Image.asset('images/dice$dice1.png')),
          ),
          Expanded(
            child: TextButton(
              onPressed: () {
                changeDiceFace();
              },
              child: Image.asset('images/dice$dice2.png'),
            ),
          ),
        ],
      ),
    );
  }
}


