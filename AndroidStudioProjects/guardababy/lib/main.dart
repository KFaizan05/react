import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: WelcomeScreen(),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Butti'),
      ),
      body: Center(
        child: Text(
          'GuardaBaby',
          style: TextStyle(
            fontSize: 40, // You can adjust the font size as needed
            fontWeight: FontWeight.bold,

          ),
        ),
      ),
    );
  }
}
