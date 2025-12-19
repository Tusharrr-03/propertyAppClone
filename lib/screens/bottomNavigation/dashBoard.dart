import 'package:NG.APP.Property/app_utils/helpers/text.dart';
import 'package:flutter/material.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: text("Dashboard Coming Soon", fontSize: 24, fontWeight: FontWeight.w600),
      ),
    );
  }
}
