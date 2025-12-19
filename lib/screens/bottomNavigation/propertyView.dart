import 'package:NG.APP.Property/app_utils/helpers/images.dart';
import 'package:NG.APP.Property/features/core/apiUtils/appUrls.dart';
import 'package:NG.APP.Property/screens/branchScreens/createBranchScreen.dart';
import 'package:NG.APP.Property/screens/branchScreens/editBranchScreen.dart';
import 'package:NG.APP.Property/screens/roomView.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../app_utils/helpers/colors.dart';
import '../../app_utils/helpers/fontFamily.dart';
import '../../app_utils/helpers/text.dart';
import '../../features/core/apiUtils/apiHelper.dart';
import '../../features/core/sharedPrefs/spUtils.dart';

class PropertyView extends StatefulWidget {
  const PropertyView({super.key});

  @override
  State<PropertyView> createState() => _PropertyViewState();
}

class _PropertyViewState extends State<PropertyView> {
  List<Map<String, dynamic>> branchList = [];
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    loadPropertyView();
  }

  Future<void> loadPropertyView() async {
    setState(() => isLoading = true);

    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString(SpUtil.ACCESS_TOKEN);
    print("Hi >>>> $token");

    if (token == null) {
      setState(() => isLoading = false);
      return;
    }

    final headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token',
    };

    final response = await ApiHelper().getAPI(
      mHeaders: headers,
      url: AppUrls.getDashBoardUrl,
    );

    if (response == null || response.isEmpty) {
      branchList = [];
      setState(() => isLoading = false);
      return;
    }

    branchList = List<Map<String, dynamic>>.from(response);
    setState(() => isLoading = false);
  }

  Future<void> getBuildingOverViewUrl({
    required int branchId,
    required dynamic blockId,
  }) async {

    if (blockId == null) {
     // print("BlockId is null, API call skipped");
      return;
    }

    final prefs = await SharedPreferences.getInstance();
    final token2 = prefs.getString(SpUtil.ACCESS_TOKEN);

    final headers = {
      'Content-Type': 'application/json',
      'Authorization': 'Bearer $token2',
    };

    final response = await ApiHelper().postAPI(
      mHeaders: headers,
      params: {
        "BranchId": branchId,
        "BlockId": blockId,
      },
      url:
      "http://124.123.40.6/api/Auth/UpdateBranchToken"
          "?BranchId=$branchId&BlockId=$blockId",
    );

    if (response != null && response["accessToken"] != null) {
      await prefs.setString(
        SpUtil.UPDATED_ACCESS_TOKEN,
        response["accessToken"],
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appBackgroundColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: primaryColor,
        centerTitle: true,
        title: text(
          "Branch Management",
          fontSize: 20,
          fontWeight: FontWeight.w600,
          textColor: whiteColor,
          fontFamily: FontFamily.poppinsBold,
        ),
      ),
      body: isLoading
          ? Center(child: Image.asset(AppImages.appLogo))
          : branchList.isEmpty
          ? Center(child: text("No Branch Found"))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: branchList.length,
              itemBuilder: (context, index) {
                final branch = branchList[index];
                final List blocks = branch["blocks"] ?? [];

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
                            textColor: whiteColor,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),

                      const Divider(thickness: 3),

                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _label(branch['branchCode']),
                            const SizedBox(height: 8),
                            _row(
                              Icons.location_pin,
                              branch['propertyBranchLocation'],
                            ),
                            _row(Icons.location_city, branch['cityName']),
                            _row(Icons.phone, branch['phone']),
                            const SizedBox(height: 12),

                            /// BLOCKS (DYNAMIC)
                            Wrap(
                              spacing: 8,
                              children: List.generate(blocks.length, (blockIndex) {
                                final block = blocks[blockIndex];
                                final blockId = block["propertyBranchBlockId"];

                                /// Skip invalid blocks
                                if (blockId == null) {
                                  return const SizedBox();
                                }

                                return InkWell(
                                  onTap: () async {
                                    final branchId = branch["propertyId"];

                                   // print("Tapped BranchId => $branchId");
                                   // print("Tapped BlockId  => $blockId");

                                    await getBuildingOverViewUrl(
                                      branchId: branchId,
                                      blockId: blockId,
                                    );

                                    await Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => RoomViewScreen(
                                          branchId: branchId,
                                          blockId: blockId,
                                        ),
                                      ),
                                    );

                                    loadPropertyView();
                                  },
                                  child: _chip(block["blockName"] ?? "Block"),
                                );
                              }),
                            ),

                            const SizedBox(height: 15),

                            Row(
                              children: [
                                Expanded(
                                  child: CommonButton(
                                    text: "Edit",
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
                                    fontFamily: '',
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: CommonButton(
                                    text: "Delete",
                                    onPressed: () {},
                                    color: primaryColor.withOpacity(0.2),
                                    textColor: primaryColor,
                                    fontFamily: '',
                                    fontWeight: FontWeight.w400,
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
        backgroundColor: primaryColor,
        child: Icon(Icons.add, color: whiteColor),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => CreateBranchScreen()),
          );
        },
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
        Expanded(child: text(value ?? "")),
      ],
    );
  }
}
