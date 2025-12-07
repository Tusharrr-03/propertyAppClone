import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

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

    if (!isAuth) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String token = prefs.getString('token') ?? '';
      mHeaders['Authorization'] = 'Bearer $token';
      print("Token: $token");
    }

    try {
      var res = await http.get(Uri.parse(url), headers: mHeaders);
      print("GET Response: ${res.body}");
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

    // Initialize headers safely
    mHeaders ??= {};
    mHeaders['Content-Type'] = 'application/json';

    if (!isAuth) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String token = prefs.getString('token') ?? '';
      mHeaders['Authorization'] = 'Bearer $token';
    }

    try {
      var res = await http.post(
        Uri.parse(url),
        body: params != null ? jsonEncode(params) : null,
        headers: mHeaders,
      );
      print("POST Response: ${res.body}");
      return returnResponse(res);
    } on SocketException catch (e) {
      throw NoInternetException(errorMessage: e.toString());
    } catch (e) {
      throw (e.toString());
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
