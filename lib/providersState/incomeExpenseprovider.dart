import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:vehiclemanagement/models/income.dart';
import 'package:vehiclemanagement/reusable/http/httpRequest.dart';

import '../models/expense.dart';

class IncomeExpenseProvider with ChangeNotifier {
  double _totalExpense = 0.0;

  double _totalIncome = 0.0;
  double _totalProfit = 0.0;
  List<dynamic> _expenses = [];
  List<dynamic> _incomes = [];

  List<dynamic> get expenses => _expenses;
  List<dynamic> get incomes => _incomes;

  double get totalIncome => _totalIncome;
  double get totalExpense => _totalExpense;
  double get totalProfit => _totalProfit;

  void updateTotalIncome(double newIncome) {
    _totalIncome = newIncome;
    notifyListeners();
  }

  void CaltotalProfit() {
    _totalProfit = _totalIncome - totalExpense;
  }

  Future<void> fetchTotalIncome(int vehicleId,
      {String? startDate, String? endDate}) async {
    print({vehicleId, startDate, endDate});
    String url = 'api/totalincome/$vehicleId';

    // Append start_date and end_date to URL if provided
    if (startDate != null && endDate != null) {
      url += '?start_date=$startDate&end_date=$endDate';
    }

    try {
      final response = await httpGet(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        _totalIncome = double.parse(data['total_income'].toString());
        print(
            "--------------------------------------------------------------------------------${_totalIncome}");

        print("${_totalIncome}");
        notifyListeners();
      } else {
        throw Exception("Failed to load total expenses");
      }
    } catch (e) {
      print("Error fetching total expenses: $e");
      throw Exception("Failed to load total expenses");
    }
  }

  Future<void> fetchincome(int vehicleId,
      {String? startDate, String? endDate}) async {
    String url = 'api/vehicle-income/$vehicleId';

    if (startDate != null && endDate != null) {
      url += '?start_date=$startDate&end_date=$endDate';
    }
    try {
      final response = await httpGet(url);
      if (response.statusCode == 200) {
        dynamic jsonResponse = jsonDecode(response.body)['incomes'];

        if (jsonResponse != null) {
          _incomes = jsonResponse.map((data) => Income.fromJson(data)).toList();
        } else {
          _incomes = [];
        }
      }
    } catch (e) {
      print("Error fetching expenses: $e");
      throw Exception("Failed to  expenses");
    }
  }

  void updateTotalExpense(double newExpense) {
    _totalExpense = newExpense;
    notifyListeners();
  }

  Future<void> fetchAllIncome() async {
    String url = 'api/incomes';

    try {
      final response = await httpGet(url);
      if (response.statusCode == 200) {
        // print(response.body);
        dynamic jsonResponse = jsonDecode(response.body);

        if (jsonResponse != null) {
          _incomes = jsonResponse.map((data) => Income.fromJson(data)).toList();

          print(_incomes);
        } else {
          _incomes = [];
        }
      }
    } catch (e) {
      print("Error fetching incomes: $e");
      throw Exception("Failed to  incomes");
    }
  }

  Future<void> fetchAllExpenses() async {
    String url = 'api/expenses';

    try {
      final response = await httpGet(url);
      if (response.statusCode == 200) {
        dynamic jsonResponse = jsonDecode(response.body);

        if (jsonResponse != null) {
          _expenses =
              jsonResponse.map((data) => Expense.fromJson(data)).toList();
        } else {
          _expenses = [];
        }
      }
    } catch (e) {
      print("Error fetching expenses: $e");
      throw Exception("Failed to  expenses");
    }
  }

  Future<void> fetchExpenses(int vehicleId,
      {String? startDate, String? endDate}) async {
    String url = 'api/vehicle-expense/$vehicleId';

    if (startDate != null && endDate != null) {
      url += '?start_date=$startDate&end_date=$endDate';
    }
    try {
      final response = await httpGet(url);
      if (response.statusCode == 200) {
        dynamic jsonResponse = jsonDecode(response.body)['expenses'];

        if (jsonResponse != null) {
          _expenses =
              jsonResponse.map((data) => Expense.fromJson(data)).toList();
        } else {
          _expenses = [];
        }
      }
    } catch (e) {
      print("Error fetching expenses: $e");
      throw Exception("Failed to  expenses");
    }
  }

  Future<void> fetchTotalExpense(int vehicleId,
      {String? startDate, String? endDate}) async {
    String url = 'api/totalexpense/$vehicleId';

    // Append start_date and end_date to URL if provided
    if (startDate != null && endDate != null) {
      url += '?start_date=$startDate&end_date=$endDate';
    }

    try {
      final response = await httpGet(url);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        _totalExpense =
            double.parse(data['total_expense'].toString()); // Parse as double
        notifyListeners();
      } else {
        throw Exception("Failed to load total expenses");
      }
    } catch (e) {
      print("Error fetching total expenses: $e");
      throw Exception("Failed to load total expenses");
    }
  }
}
