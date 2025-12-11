import 'package:NG.APP.Property/screens/branchScreens/createBranchScreen.dart';
import 'package:NG.APP.Property/screens/branchScreens/editBranchScreen.dart';
import 'package:flutter/material.dart';

import '../app_utils/helpers/colors.dart';
import '../app_utils/helpers/fontFamily.dart';
import '../app_utils/helpers/text.dart';

class DashBoard extends StatelessWidget {
  const DashBoard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appBackgroundColor,
      appBar: AppBar(
        backgroundColor: appBackgroundColor,
        centerTitle: true,
        title: text(
          "Branch Management",
          fontSize: 20,
          fontWeight: FontWeight.w600,
          textColor: primaryColor,
          fontFamily: FontFamily.poppinsBold,
          isCentered: true,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Container(
              width: MediaQuery.sizeOf(context).width,
              height: MediaQuery.sizeOf(context).height * 0.5,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(21),
                color: whiteColor,
              ),
              child: Column(
                children: [
                  // Image and Property name
                  Expanded(
                    flex: 1,
                    child: Container(
                      width: MediaQuery.sizeOf(context).width,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(21),
                          topRight: Radius.circular(21),
                        ),
                        color: whiteColor,
                        image: DecorationImage(
                          image: NetworkImage(
                            "https://images.unsplash.com/photo-1600585154340-be6161a56a0c?auto=format&fit=crop&w=600&q=80",
                          ),
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.only(left: 10),
                        child: Align(
                          alignment: Alignment.bottomLeft,
                          child: text("PG Name", textColor: whiteColor),
                        ),
                      ),
                    ),
                  ),
                  Divider(color: primaryColor, height: 5, thickness: 4),

                  // Details
                  Expanded(
                    flex: 2,
                    child: Padding(
                      padding: EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Property Code
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 7,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: primaryColor,
                              borderRadius: BorderRadius.circular(21),
                            ),
                            child: text(
                              "PG Code",
                              textColor: whiteColor,
                              fontWeight: FontWeight.w700,
                              fontFamily: FontFamily.poppinsMedium,
                            ),
                          ),
                          SizedBox(height: 10),

                          // Property branch Location
                          Row(
                            children: [
                              Icon(
                                Icons.location_pin,
                                size: 18,
                                color: linerGradient2Color,
                              ),
                              SizedBox(width: 5),
                              text(
                                "PG Name",
                                fontWeight: FontWeight.w700,
                                fontFamily: FontFamily.poppinsMedium,
                              ),
                            ],
                          ),
                          SizedBox(height: 10),

                          // City
                          Row(
                            children: [
                              Icon(
                                Icons.location_city,
                                size: 18,
                                color: greyColor,
                              ),
                              SizedBox(width: 5),
                              text(
                                "City Name",
                                fontWeight: FontWeight.w700,
                                fontFamily: FontFamily.poppinsMedium,
                              ),
                            ],
                          ),
                          SizedBox(height: 10),

                          // Lable Buttons
                          Row(
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 11,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: primaryColor.withOpacity(0.3),
                                  borderRadius: BorderRadius.circular(11),
                                ),
                                child: text(
                                  "PG Code",
                                  textColor: primaryColor,
                                  fontWeight: FontWeight.w700,
                                  fontFamily: FontFamily.poppinsMedium,
                                  fontSize: 12,
                                ),
                              ),
                              SizedBox(width: 7),
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 11,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: primaryColor.withOpacity(0.3),
                                  borderRadius: BorderRadius.circular(11),
                                ),
                                child: text(
                                  "PG Code",
                                  textColor: primaryColor,
                                  fontWeight: FontWeight.w700,
                                  fontFamily: FontFamily.poppinsMedium,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10),

                          // Phone Number
                          Row(
                            children: [
                              Icon(Icons.phone, size: 18, color: primaryColor),
                              SizedBox(width: 5),
                              text(
                                "Phone number",
                                fontWeight: FontWeight.w500,
                                fontFamily: FontFamily.poppins,
                                textColor: greyColor,
                              ),
                            ],
                          ),
                          SizedBox(height: 10),

                          // Buttons
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                width: MediaQuery.sizeOf(context).width * 0.39,
                                child: CommonButton(
                                  text: "Edit",
                                  onPressed: () {
                                    Navigator.push(context, MaterialPageRoute(builder: (context) => EditBranchScreen()));
                                  },
                                  fontFamily: FontFamily.poppinsBold,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12,
                                  textColor: Colors.brown,
                                  color: Colors.yellow,
                                ),
                              ),
                              SizedBox(width: 7),
                              Container(
                                width: MediaQuery.sizeOf(context).width * 0.39,
                                child: CommonButton(
                                  text: "Delete",
                                  onPressed: () {},
                                  fontFamily: FontFamily.poppinsBold,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 12,
                                  textColor: primaryColor,
                                  color: primaryColor.withOpacity(0.3),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 10),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Add Branch Code
          Navigator.push(context, MaterialPageRoute(builder: (_) => CreateBranchScreen()));
        },
        child: Icon(Icons.add, color: whiteColor),
        backgroundColor: primaryColor,
      ),
    );
  }
}
