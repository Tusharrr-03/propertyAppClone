import 'package:NG.APP.Property/app_utils/helpers/images.dart';
import 'package:NG.APP.Property/features/core/apiUtils/appUrls.dart';
import 'package:NG.APP.Property/screens/branchScreens/createBranchScreen.dart';
import 'package:NG.APP.Property/screens/branchScreens/editBranchScreen.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../app_utils/helpers/colors.dart';
import '../app_utils/helpers/fontFamily.dart';
import '../app_utils/helpers/text.dart';
import '../features/core/apiUtils/apiHelper.dart';
import '../features/core/sharedPrefs/spUtils.dart';

class DashBoard extends StatefulWidget {
  const DashBoard({super.key});

  @override
  State<DashBoard> createState() => _DashBoardState();
}

class _DashBoardState extends State<DashBoard> {
  List<Map<String, dynamic>> branchList = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    loadDashBoard();
  }

  Future<void> loadDashBoard() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString(SpUtil.ACCESS_TOKEN);

    Map<String, String> headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };

    final response = await ApiHelper().getAPI(
      mHeaders: headers,
      url: AppUrls.getDashBoardUrl,
    );

    branchList = List<Map<String, dynamic>>.from(
      response.map((e) => Map<String, dynamic>.from(e)),
    );

    setState(() {});
  }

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
      body: isLoading
          ? Center(child: Image.asset(AppImages.appLogo))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: branchList.length,
              itemBuilder: (context, index) {
                final branch = branchList[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(21),
                  ),
                  elevation: 4,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // IMAGE
                      AspectRatio(
                        aspectRatio: 16 / 9,
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(21),
                              topRight: Radius.circular(21),
                            ),
                            image: DecorationImage(
                              image: NetworkImage(
                                branch['branchLogo'] ??
                                    "https://images.unsplash.com/photo-1600585154340-be6161a56a0c",
                              ),
                              fit: BoxFit.cover,
                            ),
                          ),
                          padding: const EdgeInsets.all(10),
                          alignment: Alignment.bottomLeft,
                          child: text(
                            branch['branchName'] ?? "",
                            textColor: blackColor,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),

                      const Divider(thickness: 3),

                      /// DETAILS
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            /// Branch Code
                            _label(branch['branchCode']),

                            const SizedBox(height: 10),

                            /// Location
                            _row(
                              Icons.location_pin,
                              branch['propertyBranchLocation'],
                            ),

                            const SizedBox(height: 6),

                            /// City
                            _row(Icons.location_city, branch['cityName']),

                            const SizedBox(height: 6),

                            /// Phone
                            _row(Icons.phone, branch['phone']),

                            const SizedBox(height: 10),

                            /// Property Type
                            Wrap(
                              spacing: 8,
                              children: [
                                _chip(branch['propertyTypeName']),
                                if (branch['pgHostelTypeName'] != null)
                                  _chip(branch['pgHostelTypeName']),
                              ],
                            ),

                            const SizedBox(height: 15),

                            /// BUTTONS
                            Row(
                              children: [
                                Expanded(
                                  child: CommonButton(
                                    text: "Edit",
                                    fontFamily: FontFamily.poppinsBold,
                                    fontWeight: FontWeight.w600,
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => EditBranchScreen(),
                                        ),
                                      );
                                    },
                                    color: Colors.yellow,
                                    textColor: Colors.brown,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: CommonButton(
                                    text: "Delete",
                                    fontFamily: FontFamily.poppinsBold,
                                    fontWeight: FontWeight.w600,
                                    onPressed: () {},
                                    color: primaryColor.withOpacity(0.2),
                                    textColor: primaryColor,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Add Branch Code
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => CreateBranchScreen()),
          );
        },
        child: Icon(Icons.add, color: whiteColor),
        backgroundColor: primaryColor,
      ),
    );
  }

  Widget _label(String? textValue) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: primaryColor,
        borderRadius: BorderRadius.circular(21),
      ),
      child: text(
        textValue ?? "",
        textColor: whiteColor,
        fontWeight: FontWeight.w700,
        fontSize: 12,
      ),
    );
  }

  Widget _chip(String? value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: primaryColor.withOpacity(0.2),
        borderRadius: BorderRadius.circular(11),
      ),
      child: text(
        value ?? "",
        fontSize: 12,
        textColor: primaryColor,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _row(IconData icon, String? value) {
    return Row(
      children: [
        Icon(icon, size: 18, color: primaryColor),
        const SizedBox(width: 5),
        Expanded(child: text(value ?? "", fontWeight: FontWeight.w600)),
      ],
    );
  }
}
