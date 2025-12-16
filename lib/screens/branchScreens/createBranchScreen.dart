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
  List<Map<String, dynamic>> propertyTypeTabs = [];
  List<Map<String, dynamic>> pgHostelTypeList = [];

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
        "floors": floorController.text.trim(),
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
    required bool isPg,
    int? pgHostelType,
    required List<Map<String, dynamic>> blocks,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString(SpUtil.ACCESS_TOKEN);

    final headers = {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };

    final Map<String, dynamic> body = {
      "propertybranchname": residentialController.text.trim(),
      "phone": phoneController.text.trim(),
      "citysk": cityList.firstWhere(
            (c) => c["value"] == selectedCity,
        orElse: () => {"id": null},
      )["id"],
      "propertybranchaddress": addressController.text.trim(),
      "propertybranchlocation": locationController.text.trim(),
      "propertytype": propertyType,
      "propertybranchblock": blocks,
    };

    // ONLY FOR PG
    if (isPg && pgHostelType != null && pgHostelType != 0) {
      body["pghosteltype"] = pgHostelType;
    }


    await ApiHelper().postAPI(
      url: AppUrls.createBranchUrl,
      mHeaders: headers,
      params: body,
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
                    isPg: isPg,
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


