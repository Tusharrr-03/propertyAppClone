import 'dart:convert';
import 'package:NG.APP.Property/app_utils/helpers/colors.dart';
import 'package:NG.APP.Property/app_utils/helpers/textFormField.dart';
import 'package:NG.APP.Property/app_utils/widgets/tabViewBrnach.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../../app_utils/helpers/fontFamily.dart';
import '../../app_utils/helpers/text.dart';

class CreateBranchScreen extends StatefulWidget {
  const CreateBranchScreen({super.key});

  @override
  State<CreateBranchScreen> createState() => _CreateBranchScreenState();
}

class _CreateBranchScreenState extends State<CreateBranchScreen> {
  var residentialController = TextEditingController();
  var locationController = TextEditingController();
  var addressController = TextEditingController();
  var phoneController = TextEditingController();
  var floorController = TextEditingController();
  var blockController = TextEditingController();

  List<String> cityList = ['Jodhpur', "Jaipur"];
  String? selectedCity;
  bool isCityLoading = true;
  bool isChecked = false;

  Future<void> fetchCities() async {
    try {
      final res = await http.get(
        Uri.parse(
          "http://124.123.40.6/api/Shared/GetAppConfiguration?configurationType=city",
        ),
      );

      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);

        setState(() {
          cityList = List<String>.from(data.map((e) => e["cityName"]));
          isCityLoading = false;
        });
      } else {
        setState(() => isCityLoading = false);
      }
    } catch (e) {
      print("City API Error: $e");
      setState(() => isCityLoading = false);
    }
  }

  List<Map<String, dynamic>> blocks = [];

  void addBlock() {
    if (blockController.text.isEmpty || floorController.text.isEmpty) return;

    setState(() {
      blocks.add({
        "name": blockController.text.trim(),
        "floors": floorController.text.trim(),
      });
    });

    blockController.clear();
    floorController.clear();
  }

  @override
  void initState() {
    super.initState();
    fetchCities();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: appBackgroundColor,
        appBar: AppBar(
          backgroundColor: appBackgroundColor,
          centerTitle: true,
          title: text(
            "Create Branch",
            fontSize: 20,
            fontWeight: FontWeight.w600,
            textColor: primaryColor,
            fontFamily: FontFamily.poppinsBold,
            isCentered: true,
          ),
          bottom: const TabBar(
            labelColor: primaryColor,
            unselectedLabelColor: Colors.grey,
            indicatorColor: primaryColor,
            tabs: [
              Tab(text: "Residential"),
              Tab(text: "PG/ Hostel"),
            ],
          ),
        ),

        // TAB VIEW
        body: TabBarView(
          children: [
            SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: BranchForm(
                    residentialController: residentialController,
                    locationController: locationController,
                    addressController: addressController,
                    phoneController: phoneController,
                    blockController: blockController,
                    floorController: floorController,
                    buttonTitle: "Save Residential",
                    cityList: cityList,
                    selectedCity: selectedCity,
                    isCityLoading: isCityLoading,
                    onCityChanged: (value) {
                      setState(() {
                        selectedCity = value;
                      });
                    },
                ),
              ),
            ),

            // SECOND TAB
            SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: BranchForm(
                  residentialController: residentialController,
                  locationController: locationController,
                  addressController: addressController,
                  phoneController: phoneController,
                  blockController: blockController,
                  floorController: floorController,
                  buttonTitle: "Save PG/Hostel",
                  cityList: cityList,
                  selectedCity: selectedCity,
                  isCityLoading: isCityLoading,
                  showHostelDropdown: true,
                  onCityChanged: (value) {
                    setState(() {
                      selectedCity = value;
                    });
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
