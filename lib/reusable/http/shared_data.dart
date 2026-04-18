import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '/models/user.dart';

Future<dynamic> sharedData() async {
  final prefs = await SharedPreferences.getInstance();
  var extractedUserData = {};

  if (prefs.containsKey('user')) {
    extractedUserData =
        json.decode(prefs.getString('user')!) as Map<String, dynamic>;
  }

  return extractedUserData;
}

Future<void> saveUser(dynamic user, String token) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  String userJson = jsonEncode(user);
  await prefs.setString('token', token);
  await prefs.setString('user', userJson);
}

Future<String?> getToken() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  print(prefs.getString('token'));

  return prefs.getString('token');
}

Future<void> logout(BuildContext context) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.remove('token');
  await prefs.remove('user');
  Navigator.of(context).pushReplacementNamed('/login');
}
