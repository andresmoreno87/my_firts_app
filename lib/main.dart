import 'package:flutter/material.dart';
import 'paywall_screen.dart';

void main() {
  runApp(
    const MaterialApp(
      home: Scaffold(
        body: MyBackGround(color1: Color.fromARGB(255, 21, 8, 24), color2: Color.fromARGB(255, 153, 60, 196)),
      ),    // Scaffold
    ),      // MaterialApp
  );        // runApp
}