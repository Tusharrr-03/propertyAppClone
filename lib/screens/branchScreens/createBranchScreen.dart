/*import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:NG.APP.Property/app_utils/helpers/colors.dart';
import 'package:NG.APP.Property/app_utils/helpers/text.dart';
import 'package:NG.APP.Property/app_utils/helpers/fontFamily.dart';
import 'package:NG.APP.Property/app_utils/widgets/tabViewBrnach.dart';

import 'package:NG.APP.Property/features/core/apiUtils/apiHelper.dart';
import 'package:NG.APP.Property/features/core/apiUtils/appUrls.dart';
import 'package:NG.APP.Property/features/core/sharedPrefs/spUtils.dart';

import '../../features/core/apiUtils/masterClass.dart';

class CreateBranchScreen extends StatefulWidget {
  const CreateBranchScreen({super.key});

  @override
  State<CreateBranchScreen> createState() => _CreateBranchScreenState();
}

class _CreateBranchScreenState extends State<CreateBranchScreen> {
  /// Controllers
  final residentialController = TextEditingController();
  final locationController = TextEditingController();
  final addressController = TextEditingController();
  final phoneController = TextEditingController();
  final floorController = TextEditingController();
  final blockController = TextEditingController();

  /// Dropdown data
  List<Map<String, dynamic>> cityList = [];
  List<Map<String, dynamic>> propertyTypeList = [];

  String? selectedCity;
  String? selectedPropertyType;

  bool isCityLoading = true;
  bool isPropertyTypeLoading = true;


  /// Multiple Blocks
  List<Map<String, dynamic>> blocks = [];
  List<Map<String, dynamic>> propertyTypeTabs = [];

  void addBlock() {
    if (blockController.text.isEmpty || floorController.text.isEmpty) return;

    setState(() {
      blocks.add({
        "blockname": blockController.text.trim(),
        "sequenceno": blocks.length + 1,
        "nooffloors": floorController.text.trim(),
      });
    });

    blockController.clear();
    floorController.clear();
  }

  void removeBlock(int index) {
    setState(() {
      blocks.removeAt(index);
    });
  }

  Future<void> loadMasters() async {
    cityList = await MasterService.fetchCities();
    propertyTypeList = await MasterService.fetchPgHostelTypes();
    propertyTypeTabs = await MasterService.fetchPropertyTypes();

    setState(() {
      isCityLoading = false;
      isPropertyTypeLoading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    loadMasters();
  }


  Future<void> createBranch({
    required int propertyType,
    required int pgHostelType,
    required List<Map<String, dynamic>> blocks,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString(SpUtil.ACCESS_TOKEN);
    print("Token : $token");

    final headers = {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };

    await ApiHelper().postAPI(
      url: AppUrls.createBranchUrl,
      mHeaders: headers,
      params: {
        "propertybranchname": residentialController.text.trim(),
        "phone": phoneController.text.trim(),
        "citysk": cityList.firstWhere(
              (c) => c["value"] == selectedCity,
          orElse: () => {"id": null},
        )["id"],
        "propertybranchaddress": addressController.text.trim(),
        "propertybranchlocation": locationController.text.trim(),
        "propertytype": propertyType,
        "pghosteltype": pgHostelType,
        "propertybranchblock": blocks.map((b) => {
          "blockname": b["name"],
          "nooffloors": b["floors"],
        }).toList(),
      },
    );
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
              Tab(text: "PG / Hostel"),
            ],
          ),
        ),

        body: TabBarView(
          children: [

            SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: BranchForm(
                residentialController: residentialController,
                locationController: locationController,
                addressController: addressController,
                phoneController: phoneController,
                blockController: blockController,
                floorController: floorController,
                cityList: cityList,
                selectedCity: selectedCity,
                isCityLoading: isCityLoading,
                buttonTitle: "Save Residential",

                onCityChanged: (val) {
                  setState(() => selectedCity = val);
                },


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


            SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: BranchForm(
                residentialController: residentialController,
                locationController: locationController,
                addressController: addressController,
                phoneController: phoneController,
                blockController: blockController,
                floorController: floorController,
                cityList: cityList,
                selectedCity: selectedCity,
                isCityLoading: isCityLoading,
                showHostelDropdown: true,
                propertyTypeList: propertyTypeList,
                selectedPropertyType: int.parse(selectedPropertyType ?? "0"),
                isPropertyTypeLoading: isPropertyTypeLoading,
                buttonTitle: "Save PG / Hostel",

                onCityChanged: (val) {
                  setState(() => selectedCity = val);
                },

                onPropertyTypeChanged: (val) {
                  setState(() => selectedPropertyType = val);
                },

                onPressed: (blocks) {
                  createBranch(
                    propertyType: 38,
                    pgHostelType: int.parse(selectedPropertyType ?? "0"),
                    blocks: blocks,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}*/


import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:NG.APP.Property/app_utils/helpers/colors.dart';
import 'package:NG.APP.Property/app_utils/helpers/text.dart';
import 'package:NG.APP.Property/app_utils/helpers/fontFamily.dart';

import 'package:NG.APP.Property/features/core/apiUtils/apiHelper.dart';
import 'package:NG.APP.Property/features/core/apiUtils/appUrls.dart';
import 'package:NG.APP.Property/features/core/sharedPrefs/spUtils.dart';

import '../../features/core/apiUtils/masterClass.dart';
import '../../app_utils/widgets/tabViewBrnach.dart';

class CreateBranchScreen extends StatefulWidget {
  const CreateBranchScreen({super.key});

  @override
  State<CreateBranchScreen> createState() => _CreateBranchScreenState();
}

class _CreateBranchScreenState extends State<CreateBranchScreen> {
  /// Controllers
  final residentialController = TextEditingController();
  final locationController = TextEditingController();
  final addressController = TextEditingController();
  final phoneController = TextEditingController();
  final floorController = TextEditingController();
  final blockController = TextEditingController();

  /// Masters
  List<Map<String, dynamic>> cityList = [];
  List<Map<String, dynamic>> propertyTypeTabs = []; // PG / Residential
  List<Map<String, dynamic>> pgHostelTypeList = []; // Boys / Girls / Co Living

  String? selectedCity;
  int? selectedPgTypeId;

  bool isCityLoading = true;
  bool isLoading = true;

  /// Blocks
  List<Map<String, dynamic>> blocks = [];

  void addBlock() {
    if (blockController.text.isEmpty || floorController.text.isEmpty) return;

    setState(() {
      blocks.add({
        "blockname": blockController.text.trim(),
        "nooffloors": floorController.text.trim(),
      });
    });

    blockController.clear();
    floorController.clear();
  }

  void removeBlock(int index) {
    setState(() {
      blocks.removeAt(index);
    });
  }

  /// Load all masters
  Future<void> loadMasters() async {
    cityList = await MasterService.fetchCities();
    propertyTypeTabs = await MasterService.fetchPropertyTypes();
    pgHostelTypeList = await MasterService.fetchPgHostelTypes();

    setState(() {
      isCityLoading = false;
      isLoading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    loadMasters();
  }

  /// Create Branch API
  Future<void> createBranch({
    required int propertyType,
    required int pgHostelType,
    required List<Map<String, dynamic>> blocks,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString(SpUtil.ACCESS_TOKEN);

    final headers = {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };

    await ApiHelper().postAPI(
      url: AppUrls.createBranchUrl,
      mHeaders: headers,
      params: {
        "propertybranchname": residentialController.text.trim(),
        "phone": phoneController.text.trim(),
        "citysk": cityList.firstWhere(
              (c) => c["value"] == selectedCity,
          orElse: () => {"id": null},
        )["id"],
        "propertybranchaddress": addressController.text.trim(),
        "propertybranchlocation": locationController.text.trim(),
        "propertytype": propertyType, // PG / Residential
        "pghosteltype": pgHostelType, // ONLY PG
        "propertybranchblock": blocks,
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return DefaultTabController(
      length: propertyTypeTabs.length,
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
          ),
          bottom: TabBar(
            indicatorColor: primaryColor,
            labelColor: primaryColor,
            unselectedLabelColor: Colors.grey,
            tabs: propertyTypeTabs
                .map((type) => Tab(text: type['value']))
                .toList(),
          ),
        ),
        body: TabBarView(
          children: propertyTypeTabs.map((type) {
            final bool isPg =
            type['value'].toString().toLowerCase().contains("pg");

            return SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: BranchForm(
                residentialController: residentialController,
                locationController: locationController,
                addressController: addressController,
                phoneController: phoneController,
                blockController: blockController,
                floorController: floorController,

                cityList: cityList,
                selectedCity: selectedCity,
                isCityLoading: isCityLoading,

                // PG dropdown WILL SHOW
                showHostelDropdown: isPg,
                propertyTypeList: pgHostelTypeList,
                selectedPropertyType: selectedPgTypeId,

                buttonTitle:
                isPg ? "Save PG / Hostel" : "Save Residential",

                onCityChanged: (val) {
                  setState(() => selectedCity = val);
                },

                onPropertyTypeChanged: (val) {
                  setState(() => selectedPgTypeId = int.parse(val.toString()));
                },

                onPressed: (blocks) {
                  createBranch(
                    propertyType: type['id'],
                    pgHostelType: isPg ? selectedPgTypeId ?? 0 : 0,
                    blocks: blocks,
                  );
                },
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}


