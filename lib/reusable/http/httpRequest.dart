import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import "shared_data.dart";

// 54.187.200.255
// 34.213.214.55
// 35.164.95.156
// 44.230.95.183
// 44.229.200.200
//var backendUrl = 'https://vehicleman.onrender.com';
var backendUrl = 'http://192.168.100.216:8080';
Future<dynamic> getSharedData() async {
  final prefs = await SharedPreferences.getInstance();
  dynamic token;

  if (prefs.getString("token") != null) {
    token = await getToken();
    print("token................ : $token");
  } else {}

  final headers = <String, String>{
    'Content-Type': 'application/json',
    'accept': 'application/json',
    'Authorization': 'Bearer $token',
  };

  final data = {'headers': headers};
  return data;
}

Future<dynamic> httpPost(String apiUrl, dynamic data) async {
  try {
    final url = Uri.parse('$backendUrl/$apiUrl');
    final prefsData = await getSharedData();
    final response = await http.post(
      url,
      headers: prefsData['headers'],
      body: data,
    );

    return response;
  } catch (error) {
    print(error.toString());
    return error;
  }
}

Future<dynamic> httpPut(String apiUrl, dynamic data) async {
  try {
    final url = Uri.parse('$backendUrl/$apiUrl');
    final prefsData = await getSharedData();
    final response = await http.put(
      url,
      headers: prefsData['headers'],
      body: data,
    );

    return response;
  } catch (error) {
    print(error.toString());
    return error;
  }
}

Future<dynamic> httpPostLogin(String apiUrl, dynamic data) async {
  try {
    final url = Uri.parse('$backendUrl/$apiUrl');
    final prefs = await getSharedData();
    final response = await http.post(
      url,
      headers: prefs['headers'],
      body: jsonEncode(data),
    );

    return response;
  } catch (error) {
    print(error.toString());
    return error;
  }
}

Future<dynamic> httpGet(String apiUrl) async {
  try {
    final url = Uri.parse('$backendUrl/$apiUrl');
    final prefs = await getSharedData();
    final response = await http.get(url, headers: prefs['headers']);
    return response;
  } catch (error) {
    print(error.toString());
  }
}
