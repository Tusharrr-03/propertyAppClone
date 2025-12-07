import 'package:flutter/material.dart';
import 'package:ng_property_app/screens/splashScreen.dart';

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
