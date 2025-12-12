import 'dart:convert';
import 'package:NG.APP.Property/app_utils/helpers/colors.dart';
import 'package:NG.APP.Property/app_utils/helpers/textFormField.dart';
import 'package:NG.APP.Property/app_utils/widgets/tabViewBrnach.dart';
import 'package:NG.APP.Property/features/core/apiUtils/apiHelper.dart';
import 'package:NG.APP.Property/features/core/apiUtils/appUrls.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';


import '../../app_utils/helpers/fontFamily.dart';
import '../../app_utils/helpers/text.dart';
import '../../features/core/sharedPrefs/spUtils.dart';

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

  //blank list for blocks


  List<Map<String, dynamic>> cityList = [];
  String? selectedCity;

  bool isCityLoading = true;
  bool isChecked = false;

  List<Map<String, dynamic>> propertyTypeList = [];
  String? selectedPropertyType;
  bool isPropertyTypeLoading = true;


  Future<void> fetchCities() async {
    try {
      final res = await http.get(
        Uri.parse(
          "http://124.123.40.6/api/Shared/GetAppConfiguration?configurationType=city",
        ),
      );
      print("API Status Code: ${res.statusCode}");
      print("API Response Body: ${res.body}");



      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);

        setState(() {
          cityList = List<Map<String, dynamic>>.from(
              data.map((e) => {
                "id": e["id"],
                "value": e["value"],}),);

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

  Future<void> fetchPropertyTypes() async {
    try {
      final res = await http.get(
        Uri.parse("http://124.123.40.6/api/Shared/GetAppConfiguration?configurationType=pg_hostel_type"),
      );
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        setState(() {
          propertyTypeList = List<Map<String, dynamic>>.from(
            data.map((e) => {
              "id": e["id"],
              "value": e["value"], // PG/Hostel, Residential
            }),
          );
          selectedPropertyType = null; // start with "Select Type"
          isPropertyTypeLoading = false;
        });
      } else {
        setState(() => isPropertyTypeLoading = false);
      }
    } catch (e) {
      print("Property Type API Error: $e");
      setState(() => isPropertyTypeLoading = false);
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
    fetchPropertyTypes();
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
                    onPressed: () async {
                      final prefs = await SharedPreferences.getInstance();

                      final token = prefs.getString( SpUtil.ACCESS_TOKEN);
                      final mHeaders = {
                        'Content-Type': 'application/json',
                        if (token != null) 'Authorization': 'Bearer $token',
                      };

                      // Hit API
                      ApiHelper().postAPI(
                        url: AppUrls.createBranchUrl,
                        mHeaders: mHeaders,
                        params: {
                          "propertybranchname": residentialController.text.trim(),
                          "phone": phoneController.text.trim(),
                          "citysk": cityList.firstWhere(
                                (c) => c["value"] == selectedCity,
                            orElse: () => {"id": null},
                          )["id"],
                          "propertybranchaddress": addressController.text.trim(),
                          "propertytype": 38,
                          "pghosteltype": 0,
                          "propertybranchlocation": "santhnagar",
                          "propertybranchblock": [
                            {
                              "blockname": blockController.text.trim(),
                              "sequenceno": 1,
                              "nooffloors": floorController.text.trim()
                            }
                          ]

                        },
                      );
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
                  propertyTypeList: propertyTypeList,
                  selectedPropertyType: selectedPropertyType,
                  isPropertyTypeLoading: isPropertyTypeLoading,
                  onPropertyTypeChanged: (value) {
                    setState(() {
                      selectedPropertyType = value;
                    });
                  },
                  onCityChanged: (value) {
                    setState(() {
                      selectedCity = value;
                    });
                  },
                  onPressed: ()async {
                    final prefs = await SharedPreferences.getInstance();
                    final token = prefs.getString(SpUtil.ACCESS_TOKEN);
                    final mHeaders = {
                      'Content-Type': 'application/json',
                      if (token != null) 'Authorization': 'Bearer $token',
                    };
                    ApiHelper().postAPI(
                      url: AppUrls.createBranchUrl,
                      mHeaders: mHeaders,
                      params: {
                        "propertybranchname": residentialController.text.trim(),
                        "phone": phoneController.text.trim(),
                        "citysk": cityList.firstWhere(
                              (c) => c["value"] == selectedCity,
                          orElse: () => {"id": null},
                        )["id"],
                        "propertybranchaddress": addressController.text.trim(),
                        "propertytype": 38, // PG/Hostel ID
                        "pghosteltype": selectedPropertyType, // dynamic type
                        "propertybranchlocation": locationController.text.trim(),
                        "propertybranchblock": [
                          {
                            "blockname": blockController.text.trim(),
                            "sequenceno": 1,
                            "nooffloors": floorController.text.trim()
                          }
                        ]
                      },
                    );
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
