import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vehiclemanagement/reusable/http/shared_data.dart';
import '../reusable/http/httpRequest.dart';

class LoginService {
  static Future<bool> login(
      BuildContext context, String email, String password) async {
    final data = {
      'email': email,
      'password': password,
    };
    try {
      var response = await httpPostLogin('login', data);
      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);
        print(responseData);
        final token = responseData['token'];
        final user = responseData['user'];
        //Save user into preference
        await saveUser(user, token);

        Navigator.of(context).pushReplacementNamed('/dashboard');

        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Login successful!')),
        );

        return true; // Login successful
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Login failed. Please try again.')),
        );
        return false; // Login failed
      }
    } catch (e) {
      print('Error during login: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error during login. Please try again later.')),
      );
      return false; // Error occurred
    }
  }
}
