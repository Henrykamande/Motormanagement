import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:vehiclemanagement/models/expense_category.dart';
import 'package:vehiclemanagement/models/vehicle.dart';
import 'package:vehiclemanagement/reusable/horizontalmenu.dart';

import '../providersState/incomeExpenseprovider.dart';
import '../reusable/http/httpRequest.dart';

class AddExpensePage extends StatefulWidget {
  final Vehicle vehicle;

  AddExpensePage({required this.vehicle});

  @override
  _AddExpensePageState createState() => _AddExpensePageState();
}

class _AddExpensePageState extends State<AddExpensePage> {
  final _formKey = GlobalKey<FormState>();

  ExpenseCategory? _expenseCategory;
  late double _amount;
  late String _description;
  late String _receipt;
  late DateTime _expenseDate;
  late DateTime _selectedDate = DateTime.now(); // Initialize with today's date

  List<dynamic> _categories = [];

  @override
  void initState() {
    super.initState();
    _fetchCategories();
  }

  Future<void> _fetchCategories() async {
    final response = await httpGet("api/expensecat");

    if (response.statusCode == 200) {
      setState(() {
        List<dynamic> _categoriesJson =
            json.decode(response.body)['categories'];
        _categories = _categoriesJson
            .map((json) => ExpenseCategory.fromJson(json))
            .toList();

        print(_categories);
        if (_categories.isNotEmpty) {
          _expenseCategory = _categories[0];
        }
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to load categories, ${response.body}')),
      );
    }
  }

  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      // Format the date in ISO 8601 format without the milliseconds part
      final formattedDate = '${_selectedDate.year.toString().padLeft(4, '0')}-'
          '${_selectedDate.month.toString().padLeft(2, '0')}-'
          '${_selectedDate.day.toString().padLeft(2, '0')}T00:00:00.000Z';

      final data = json.encode({
        'vehicle_id': widget.vehicle.id,
        'category_id': _expenseCategory!.categoryId,
        'amount': _amount,
        'description': _description,
        'receipt': _receipt,
        'expense_date': formattedDate,
      });

      final response = await httpPost('api/create-expense', data);
      print(response.body);

      if (response.statusCode == 201) {
        // Update total expense in ExpenseProvider after adding an expense

        Provider.of<IncomeExpenseProvider>(context, listen: false)
            .fetchTotalExpense(widget.vehicle.id!);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Expense added successfully!')),
        );
        Navigator.pop(context); // Go back to the previous page after success
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to add expense.')),
        );
      }
    }
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now(),
    );

    if (pickedDate != null && pickedDate != _selectedDate) {
      setState(() {
        _selectedDate = pickedDate;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text('Add Expense'),
        titleTextStyle: const TextStyle(color: Colors.white),
        backgroundColor: const Color(0xFF0D47A1), // Dark Blue
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            HorizontalMenu(),
            Expanded(
              child: Form(
                key: _formKey,
                child: ListView(
                  children: <Widget>[
                    Text(
                      'Vehicle ID: ${widget.vehicle.registrationNumber}',
                      style: TextStyle(
                        fontSize: 16.0,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF0D47A1), // Dark Blue
                      ),
                    ),
                    SizedBox(height: 20),
                    if (_categories.isNotEmpty)
                      DropdownButtonFormField<ExpenseCategory>(
                        decoration: InputDecoration(
                          labelText: 'Category',
                          fillColor: Color(0xFFF1F1F1), // Light Gray
                          filled: true,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: 12.0, vertical: 16.0),
                        ),
                        items: _categories
                            .map<DropdownMenuItem<ExpenseCategory>>((category) {
                          return DropdownMenuItem<ExpenseCategory>(
                            value: category,
                            child: Text(category.categoryName),
                          );
                        }).toList(),
                        value: _categories[0],
                        onChanged: (value) {
                          setState(() {
                            _expenseCategory = value;
                          });
                        },
                        validator: (value) {
                          if (value == null) {
                            return 'Please select a category';
                          }
                          return null;
                        },
                      ),
                    if (_categories.isEmpty)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Text('Loading categories...'),
                      ),
                    SizedBox(height: 16),
                    TextFormField(
                      decoration: InputDecoration(
                        labelText: 'Amount',
                        fillColor: Color(0xFFF1F1F1), // Light Gray
                        filled: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        contentPadding: EdgeInsets.symmetric(
                            horizontal: 12.0, vertical: 16.0),
                      ),
                      keyboardType:
                          TextInputType.numberWithOptions(decimal: true),
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Please enter amount';
                        }
                        return null;
                      },
                      onSaved: (value) {
                        _amount = double.parse(value!);
                      },
                    ),
                    SizedBox(height: 16),
                    TextFormField(
                      decoration: InputDecoration(
                        labelText: 'Description',
                        fillColor: Color(0xFFF1F1F1), // Light Gray
                        filled: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        contentPadding: EdgeInsets.symmetric(
                            horizontal: 12.0, vertical: 16.0),
                      ),
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Please enter description';
                        }
                        return null;
                      },
                      onSaved: (value) {
                        _description = value!;
                      },
                    ),
                    SizedBox(height: 16),
                    TextFormField(
                      decoration: InputDecoration(
                        labelText: 'Receipt',
                        fillColor: Color(0xFFF1F1F1), // Light Gray
                        filled: true,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        contentPadding: EdgeInsets.symmetric(
                            horizontal: 12.0, vertical: 16.0),
                      ),
                      validator: (value) {
                        if (value!.isEmpty) {
                          return 'Please enter receipt';
                        }
                        return null;
                      },
                      onSaved: (value) {
                        _receipt = value!;
                      },
                    ),
                    SizedBox(height: 16),
                    GestureDetector(
                      onTap: () => _selectDate(context),
                      child: AbsorbPointer(
                        child: TextFormField(
                          decoration: InputDecoration(
                            labelText: 'Expense Date (YYYY-MM-DD)',
                            fillColor: Color(0xFFF1F1F1), // Light Gray
                            filled: true,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 12.0, vertical: 16.0),
                          ),
                          keyboardType: TextInputType.datetime,
                          controller: TextEditingController(
                              text: _selectedDate.toString().substring(0, 10)),
                          validator: (value) {
                            if (value!.isEmpty) {
                              return 'Please select expense date';
                            }
                            return null;
                          },
                        ),
                      ),
                    ),
                    SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: _submitForm,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF009688)
                            .withOpacity(0.5), // Teal with 80% opacity
                        minimumSize: const Size(double.infinity,
                            50), // Full width button with height of 50
                        padding: const EdgeInsets.symmetric(
                            vertical: 15), // Padding for vertical spacing
                        textStyle: const TextStyle(fontSize: 18), //
                        //primary: Color(0xFF009688), // Teal
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                      ),
                      child: const Text(
                        'Add Expense',
                        style: TextStyle(color: Colors.white, fontSize: 16.0),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
