import 'package:NG.APP.Property/features/core/apiUtils/apiHelper.dart';
import 'package:NG.APP.Property/screens/auth/verifyOtpScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../app_utils/helpers/colors.dart';
import '../../app_utils/helpers/fontFamily.dart';
import '../../app_utils/helpers/images.dart';
import '../../app_utils/helpers/text.dart';
import '../../app_utils/helpers/textFormField.dart';
import '../../features/core/apiUtils/appUrls.dart';
import '../../features/core/sharedPrefs/spUtils.dart';
import 'createUser.dart';

class Loginscreen extends StatefulWidget {
  const Loginscreen({super.key});

  @override
  State<Loginscreen> createState() => _LoginscreenState();
}

class _LoginscreenState extends State<Loginscreen> {
  var mobileNumberController = TextEditingController();
  var otpController = TextEditingController();
  var formKey = GlobalKey<FormState>();
  bool isOtpSent = false;

  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appBackgroundColor,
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

                text(
                  "Mobile Number",
                  textColor: blackColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
                SizedBox(height: 10),

                CustomTextFormField(
                  controller: mobileNumberController,
                  hintText: "Enter Mobile Number",
                  keyboardType: TextInputType.number,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(10),
                  ],
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Mobile number is required";
                    }
                    if (value.length != 10) {
                      return "Enter a valid 10-digit mobile number";
                    }
                    return null;
                  },
                  prefix: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset(
                          AppImages.indiaPng,
                          width: 22,
                          height: 22,
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          "+91",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 10),

                InkWell(
                  onTap: () async {
                    final isValid = formKey.currentState?.validate() ?? false;

                    if (isValid) {
                      setState(() {
                        isOtpSent = true;
                      });

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: text(
                            "OTP Sent Successfully",
                            isCentered: true,
                            textColor: primaryColor,
                            fontFamily: FontFamily.poppinsMedium
                          ),
                          backgroundColor: whiteColor,
                        ),
                      );

                      final res = await ApiHelper().postAPI(
                          url: AppUrls.loginUrl,
                          params: {
                            "phone": mobileNumberController.text,
                          }
                      );

                      if(res['phone'] != null){
                        String phone = res['phone'];

                        await SpUtil.instance.then((sp) {
                          sp.putString(SpUtil.USERPHONE, phone);
                          sp.putBool(SpUtil.IS_LOGGED_IN, true);
                        });
                      }

                      if(res["message"] == 'OTP sent'){
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => Verifyotpscreen(
                              mobileNumber: mobileNumberController.text,
                            ),
                          ),
                        );
                      } else{
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: text(
                              "Invalid Mobile Number",
                              isCentered: true,
                              textColor: primaryColor,
                              fontFamily: FontFamily.poppinsMedium
                            ),
                            backgroundColor: whiteColor,
                          ),
                        );
                      }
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
                      "Send OTP",
                      textColor: whiteColor,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      isCentered: true,
                      fontFamily: FontFamily.poppinsMedium
                    ),
                  ),
                ),


                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      Navigator.push(context, MaterialPageRoute(builder: (context) => Createuser()));
                    },
                    child: text(
                        "Signup?",
                        textColor: primaryColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        fontFamily: FontFamily.poppins
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
