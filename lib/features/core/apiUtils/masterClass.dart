import 'dart:convert';
import 'package:flutter/material.dart';

import '../apiUtils/apiHelper.dart';
import '../apiUtils/appUrls.dart';

class MasterService {

  /// Fetch Cities
  static Future<List<Map<String, dynamic>>> fetchCities() async {
    try {
      final List data = await ApiHelper().getAPI(
        url: AppUrls.getCityUrl,
      );

      return List<Map<String, dynamic>>.from(
        data.map((e) => {
          "id": e["id"],
          "value": e["value"],
        }),
      );
    } catch (e) {
      debugPrint("fetchCities error: $e");
      return [];
    }
  }

  /// Fetch Property Types (PG/Residential)
  static Future<List<Map<String, dynamic>>> fetchPropertyTypes() async {
    try {
      final List data = await ApiHelper().getAPI(
        url: AppUrls.getPropertyTypeUrl,
      );

      return List<Map<String, dynamic>>.from(
        data.map((e) => {
          "id": e["id"],
          "value": e["value"],
        }),
      );
    } catch (e) {
      debugPrint("fetchPropertyTypes error: $e");
      return [];
    }
  }

  /// Fetch Hostel Types (PG/Hostel)
  static Future<List<Map<String, dynamic>>> fetchPgHostelTypes() async {
    try {
      final List data = await ApiHelper().getAPI(
        url: AppUrls.getPgHostelUrl,
      );

      return List<Map<String, dynamic>>.from(
        data.map((e) => {
          "id": e["id"],
          "value": e["value"],
        }),
      );
    } catch (e) {
      debugPrint("fetchPropertyTypes error: $e");
      return [];
    }
  }
}
