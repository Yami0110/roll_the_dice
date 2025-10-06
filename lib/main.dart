import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(
  MaterialApp(
        home: const DicePage(),
        debugShowCheckedModeBanner: false,
      ),
  );
}

class DicePage extends StatefulWidget {
  const DicePage({super.key});

  @override
  State<DicePage> createState() => _DicePageState();
}

class _DicePageState extends State<DicePage> {
  int currentDice = 1;

  void rollDice() {
    final random = Random();
    setState(() {
      currentDice = random.nextInt(6) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Roll the Dice'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/dice-$currentDice.png', width: 150),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: rollDice,
              child: const Text('Roll'),
            ),
          ],
        ),
      ),
    );
  }
}