import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vehiclemanagement/reusable/http/httpRequest.dart';
import '../models/expense_category.dart';

class ExpenseCategoryService {
  Future<List<ExpenseCategory>> getExpenseCategories() async {
    final response = await httpGet('api/expensecat');
    if (response.statusCode == 200) {
      List<dynamic>? body = jsonDecode(response.body)['categories'];
      print(body);
      if (body != null) {
        return body
            .map((dynamic item) => ExpenseCategory.fromJson(item))
            .toList();
      } else {
        return []; // Return an empty list if categories is null
      }
    } else {
      throw Exception('Failed to load expense categories');
    }
  }

  Future<void> createExpenseCategory(String categoryName) async {
    final data = jsonEncode({
      'CategoryName': categoryName,
    });
    final response = await httpPost('api/create-expensecat', data);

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

  // Add similar methods for update and delete operations if needed
}
