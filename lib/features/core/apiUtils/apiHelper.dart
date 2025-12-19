import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../sharedPrefs/spUtils.dart';
import 'exceptionClass.dart';

class ApiHelper {
  /// GET API
  Future<dynamic> getAPI({
    required String url,
    Map<String, String>? mHeaders,
    bool isAuth = false,
  }) async {

    // Initialize headers safely
    mHeaders ??= {};
    mHeaders['Content-Type'] = 'application/json';

    // if (!isAuth) {
    //   final prefs = await SharedPreferences.getInstance();
    //   final token = prefs.getString(SpUtil.ACCESS_TOKEN);
    //
    //   if (token != null && token.isNotEmpty) {
    //     mHeaders['Authorization'] = 'Bearer $token';
    //   }
    // }

    debugPrint("POST URL => $url");
    debugPrint("POST HEADERS => $mHeaders");

    try {
      var res = await http.get(Uri.parse(url), headers: mHeaders);
      debugPrint("POST STATUS => ${res.statusCode}");
      debugPrint("POST RESPONSE => ${res.body}");
      return returnResponse(res);
    } on SocketException catch (e) {
      throw NoInternetException(errorMessage: e.toString());
    } catch (e) {
      throw (e.toString());
    }
  }

  /// POST API
  Future<dynamic> postAPI({
    required String url,
    Map<String, String>? mHeaders,
    Map<String, dynamic>? params,
    bool isAuth = false,
  }) async {

    mHeaders ??= {};
    mHeaders['Content-Type'] = 'application/json';

    // if (!isAuth) {
    //   final prefs = await SharedPreferences.getInstance();
    //   final token = prefs.getString(SpUtil.ACCESS_TOKEN);
    //
    //   if (token != null && token.isNotEmpty) {
    //     mHeaders['Authorization'] = 'Bearer $token';
    //   }
    // }

    debugPrint("POST URL => $url");
    debugPrint("POST HEADERS => $mHeaders");
    debugPrint("POST BODY => ${jsonEncode(params)}");

    try {
      final res = await http.post(
        Uri.parse(url),
        headers: mHeaders,
        body: params != null ? jsonEncode(params) : null,
      );

      debugPrint("POST STATUS => ${res.statusCode}");
      debugPrint("POST RESPONSE => ${res.body}");

      return returnResponse(res);
    } on SocketException catch (e) {
      throw NoInternetException(errorMessage: e.toString());
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  dynamic returnResponse(http.Response response) {
    switch (response.statusCode) {
      case 200:
      // Check if response is JSON
        if (response.headers['content-type']?.contains('application/json') ?? false) {
          return jsonDecode(response.body);
        } else {
          return response.body; // Return plain text response
        }

      case 400:
        throw BadRequestException(errorMessage: response.body);

      case 401:
      case 403:
        throw UnauthorizedException(errorMessage: response.body);

      case 500:
      default:
        throw FetchDataException(errorMessage: response.body);
    }
  }
}
