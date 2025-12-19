import 'package:flutter/material.dart';

import '../../app_utils/helpers/text.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: text("Profile Coming Soon", fontSize: 24, fontWeight: FontWeight.w600),
      ),
    );
  }
}
