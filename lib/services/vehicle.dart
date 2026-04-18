import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vehiclemanagement/models/vehicle.dart';
import 'package:vehiclemanagement/reusable/http/httpRequest.dart';
import '../models/expense_category.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/user.dart';

class VehicleService {
  Future<User?> getUser() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? userJson = prefs.getString('user');
    if (userJson != null) {
      Map<String, dynamic> userMap = jsonDecode(userJson);
      return User.fromJson(userMap);
    }
    return null; // Return null if no vehicle is found
  }

  Future<List<Vehicle>> getvehicles() async {
    final response = await httpGet('api/vehicle');
    if (response!.statusCode == 200) {
      List<dynamic>? body = jsonDecode(response.body)['vehicles'];
      print(body);
      if (body != null) {
        return body.map((dynamic item) => Vehicle.fromJson(item)).toList();
      } else {
        return []; // Return an empty list if categories is null
      }
    } else {
      throw Exception('Failed to load expense categories');
    }
  }

  Future<void> createVehicle(dynamic make, dynamic model, dynamic year,
      dynamic regNumber, dynamic capacity) async {
    User? user = await getUser();
    print(user);
    final data = jsonEncode({
      'makee': make,
      'model': model,
      'year': year,
      'registration_number': regNumber,
      "capacity": capacity,
      "owner_id": user!.id,
    });
    final response = await httpPost('api/create-vehicle', data);

    print(response.body);

    // final response = await http.post(
    //   Uri.parse('expense-category'),
    //   headers: {
    //     'Content-Type': 'application/json',
    //     'Authorization': 'Bearer $token',
    //   },
    //   body: jsonEncode({'category_name': categoryName}),
    // );

    if (response.statusCode != 201) {
      throw Exception('Failed to create expense category');
    }
  }

  Future<void> updateVehicle(int? vehicleId, dynamic make, dynamic model,
      dynamic year, dynamic regNumber, dynamic capacity) async {
    User? user = await getUser();

    print(vehicleId);
    final data = jsonEncode({
      'make': make,
      'model': model,
      'year': year,
      'registration_number': regNumber,
      "capacity": capacity,
      "owner_id": user!.id,
    });
    final response = await httpPut('api/update-vehicle/$vehicleId', data);
    print(response.body);
    if (response.statusCode != 200) {
      throw Exception('Failed to update vehicle');
    }
  }
  // Add similar methods for update and delete operations if needed
}
