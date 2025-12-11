import 'package:NG.APP.Property/features/core/apiUtils/apiHelper.dart';
import 'package:NG.APP.Property/features/core/apiUtils/appUrls.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:NG.APP.Property/app_utils/helpers/text.dart';

import '../../app_utils/helpers/colors.dart';
import '../../app_utils/helpers/fontFamily.dart';

class Createuser extends StatefulWidget {
  Createuser({super.key});

  @override
  State<Createuser> createState() => _CreateuserState();
}

class _CreateuserState extends State<Createuser> {
  var nameController = TextEditingController();
  var emailController = TextEditingController();
  var phoneController = TextEditingController();
  var propertyNameController = TextEditingController();

  var formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Scaffold(
        backgroundColor: appBackgroundColor,
        appBar: AppBar(
          backgroundColor: appBackgroundColor,
          centerTitle: true,
          title: text(
            "Create User",
            fontSize: 20,
            fontWeight: FontWeight.w600,
            textColor: primaryColor,
            fontFamily: FontFamily.poppinsBold,
            isCentered: true,
          ),
        ),
        body: Form(
          key: formKey,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: whiteColor,
                    borderRadius: BorderRadius.circular(21),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      text(
                        "Full Name",
                        fontSize: 13,
                        fontFamily: FontFamily.poppinsMedium,
                        fontWeight: FontWeight.w600,
                      ),
                      SizedBox(height: 10),
                      TextFormField(
                        controller: nameController,
                        decoration: InputDecoration(
                          hintText: "Full Name",
                          hintStyle: TextStyle(fontSize: 12, color: greyColor),
                          prefixIcon: Icon(Icons.person, color: primaryColor),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(11),
                            borderSide: BorderSide(color: greyColor),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(11),
                            borderSide: BorderSide(color: primaryColor),
                          ),
                        ),
                      ),
                      SizedBox(height: 16),

                      text(
                        "Mobile Number",
                        fontSize: 13,
                        fontFamily: FontFamily.poppinsMedium,
                        fontWeight: FontWeight.w600,
                      ),
                      SizedBox(height: 10),
                      TextFormField(
                        controller: phoneController,
                        keyboardType: TextInputType.phone,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(10),
                        ],
                        decoration: InputDecoration(
                          hintText: "Mobile Number",
                          hintStyle: TextStyle(fontSize: 12, color: greyColor),
                          prefixIcon: Icon(Icons.phone, color: primaryColor),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(11),
                            borderSide: BorderSide(color: greyColor),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(11),
                            borderSide: BorderSide(color: primaryColor),
                          ),
                        ),
                      ),
                      SizedBox(height: 16),

                      text(
                        "Email",
                        fontSize: 13,
                        fontFamily: FontFamily.poppinsMedium,
                        fontWeight: FontWeight.w600,
                      ),
                      SizedBox(height: 10),
                      TextFormField(
                        controller: emailController,
                        keyboardType: TextInputType.emailAddress,
                        inputFormatters: [
                          FilteringTextInputFormatter.deny(RegExp(r'\s')),
                        ],
                        decoration: InputDecoration(
                          hintText: "Email",
                          hintStyle: TextStyle(fontSize: 12, color: greyColor),
                          prefixIcon: Icon(Icons.email, color: primaryColor),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(11),
                            borderSide: BorderSide(color: greyColor),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(11),
                            borderSide: BorderSide(color: primaryColor),
                          ),
                        ),
                      ),
                      SizedBox(height: 16),

                      text(
                        "Property Name",
                        fontSize: 13,
                        fontFamily: FontFamily.poppinsMedium,
                        fontWeight: FontWeight.w600,
                      ),
                      SizedBox(height: 10),
                      TextFormField(
                        controller: propertyNameController,
                        decoration: InputDecoration(
                          hintText: "Property Name",
                          hintStyle: TextStyle(fontSize: 12, color: greyColor),
                          prefixIcon: Icon(Icons.home, color: primaryColor),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(11),
                            borderSide: BorderSide(color: greyColor),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(11),
                            borderSide: BorderSide(color: primaryColor),
                          ),
                        ),
                      ),
                      SizedBox(height: 16),

                      Container(
                        width: double.infinity,
                        child: CommonButton(
                          text: "Create Account",
                          onPressed: () {
                            ApiHelper().postAPI(
                                url: AppUrls.createUserUrl,
                                params: {
                                  "userName": "${nameController.text}",
                                  "phone": "${phoneController.text}",
                                  "email": "${emailController.text}",
                                  "propertyName": "${propertyNameController.text}",
                                  "passcode" : "Admin@123" // Pass this passcode as the static paaword
                                }
                            );
                          },
                          fontFamily: FontFamily.poppinsBold,
                          fontWeight: FontWeight.w600,
                          textColor: whiteColor,
                          color: primaryColor,
                        ),
                      ),
                      SizedBox(height: 16,),

                      text("By creating an account, you agree to Terms & Privacy.", textColor: greyColor),
                    ],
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
