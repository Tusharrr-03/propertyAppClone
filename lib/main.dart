import 'package:NG.APP.Property/screens/splashScreen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'NG Property App',
      debugShowCheckedModeBanner: false,
      home: Splashscreen(),
    );
  }
}
