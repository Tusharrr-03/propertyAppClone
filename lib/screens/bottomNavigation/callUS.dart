import 'package:flutter/material.dart';

import '../../app_utils/helpers/text.dart';

class CallUs extends StatelessWidget {
  const CallUs({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: text("Call Us Coming Soon", fontSize: 24, fontWeight: FontWeight.w600),
      ),
    );
  }
}
