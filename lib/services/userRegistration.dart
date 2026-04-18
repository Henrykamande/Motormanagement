import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:vehiclemanagement/reusable/http/httpRequest.dart';

class UserService {
  Future<bool> registerUser(String email, String password, String name) async {
    // Replace with your API endpoint

    final data = jsonEncode({
      'email': email,
      'password': password,
      'name': name,
    });

    final response = await httpPost("user", data);
    if (response.statusCode == 200) {
      return true;
    }
    return false;
  }
}
