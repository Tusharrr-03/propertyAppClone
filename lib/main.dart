import 'package:NG.APP.Property/screens/branchScreens/editBranchScreen.dart';
import 'package:NG.APP.Property/screens/navDashBoard.dart';
import 'package:NG.APP.Property/screens/roomCreation.dart';
import 'package:NG.APP.Property/screens/roomView.dart';
import 'package:NG.APP.Property/screens/splashScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'features/core/sharedPrefs/spUtils.dart';

void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await SpUtil.getInstance();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child){
        return MaterialApp(
          title: 'NG Property App',
          debugShowCheckedModeBanner: false,
          home: child,
        );
      },
      child: RoomCreationScreen(),
    );
  }
}
