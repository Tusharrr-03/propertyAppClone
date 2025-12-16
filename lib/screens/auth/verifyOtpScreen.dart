import 'package:NG.APP.Property/app_utils/helpers/textFormField.dart';
import 'package:NG.APP.Property/features/core/sharedPrefs/spUtils.dart';
import 'package:NG.APP.Property/screens/bottomNavigation/dashBoard.dart';
import 'package:NG.APP.Property/screens/navDashBoard.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:NG.APP.Property/app_utils/helpers/colors.dart';
import 'package:NG.APP.Property/screens/auth/createUser.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../app_utils/helpers/fontFamily.dart';
import '../../app_utils/helpers/images.dart';
import '../../app_utils/helpers/text.dart';
import '../../features/core/apiUtils/apiHelper.dart';
import '../../features/core/apiUtils/appUrls.dart';

class Verifyotpscreen extends StatelessWidget {
  var mobileNumber;
  Verifyotpscreen({super.key, required this.mobileNumber});

  @override
  Widget build(BuildContext context) {

    final formKey = GlobalKey<FormState>();
    final List<TextEditingController> otpControllers = List.generate(4, (_) => TextEditingController());

    return Scaffold(
      backgroundColor: appBackgroundColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: appBackgroundColor,
        centerTitle: true,
        title: text(
          "Verify OTP",
          fontSize: 20,
          fontWeight: FontWeight.w600,
          textColor: primaryColor,
          fontFamily: FontFamily.poppinsBold,
          isCentered: true,
        ),
      ),
      body: Form(
        key: formKey,
        child: Center(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 7),
            width: MediaQuery.sizeOf(context).width * 0.8,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(21)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Center(
                  child: Image.asset(
                    AppImages.appLogo,
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: 10),

                Center(
                  child: text(
                    "Welcome Back 👋",
                    fontSize: 32,
                    fontWeight: FontWeight.w700,
                    textColor: primaryColor,
                    isCentered: true,
                  ),
                ),
                SizedBox(height: 10),

                Center(
                  child: Text.rich(
                    TextSpan(
                        children: [
                          TextSpan(
                            text: "Otp send to: ",
                            style: TextStyle(
                              color: blackColor,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            )
                          ),
                          TextSpan(
                            text: "$mobileNumber",
                            style: TextStyle(
                              color: primaryColor,
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                            )
                          )
                        ]
                    )
                  ),
                ),
                SizedBox(height: 10),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(4, (index) {
                    return SizedBox(
                      width: 60,
                      child: CustomTextFormField(
                        controller: otpControllers[index],
                        hintText: "",
                        onChanged: (value) {
                          if (value!.isNotEmpty && index < 3) {
                            FocusScope.of(context).nextFocus();
                          }
                          if (value.isEmpty && index > 0) {
                            FocusScope.of(context).previousFocus();
                          }
                        },
                        validator: (_) {
                          for (var c in otpControllers) {
                            if (c.text.isEmpty) return "Enter complete OTP";
                          }
                          return null;
                        },
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(1),
                        ],
                      ),
                    );
                  }),
                ),
                SizedBox(height: 10),

                InkWell(
                  onTap: () async {
                    String finalOtp = otpControllers.map((c) => c.text).join();
                    print(finalOtp);

                    final res = await ApiHelper().postAPI(
                      url: AppUrls.verifyOtpUrl,
                      params: {
                        "phone": mobileNumber,
                        "code": '1234'
                      },
                    );

                    if (res["accessToken"] != null) {
                      String token = res["accessToken"];


                      await SpUtil.instance.then((sp) {
                        sp.putString(SpUtil.ACCESS_TOKEN, token);
                        sp.putBool(SpUtil.IS_LOGGED_IN, true);
                      });
                      print("Token saved: $token");

                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => NavDashboardScreen()),
                      );

                    } else {
                      // INVALID OTP message
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Invalid OTP, please try again."),
                        ),
                      );
                    }
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                    width: MediaQuery.sizeOf(context).width * 0.8,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.centerRight,
                        end: Alignment.centerLeft,
                        colors: [linerGradient2Color, linerGradient1Color],
                      ),
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: text(
                      "Verify OTP",
                      textColor: whiteColor,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      isCentered: true,
                    )
                  ),
                ),
                SizedBox(height: 10),

                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(onPressed: (){}, child: text("resend OTP", textColor: primaryColor)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
