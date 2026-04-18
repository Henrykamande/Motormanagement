import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:provider/provider.dart';
import 'package:vehiclemanagement/models/vehicle.dart';
import 'package:vehiclemanagement/reusable/horizontalmenu.dart';

import '../providersState/incomeExpenseprovider.dart';
import '../reusable/http/httpRequest.dart';

class AddIncomePage extends StatefulWidget {
  final Vehicle vehicle;

  AddIncomePage({required this.vehicle});

  @override
  _AddIncomePageState createState() => _AddIncomePageState();
}

class _AddIncomePageState extends State<AddIncomePage> {
  final _formKey = GlobalKey<FormState>();

  late double _amount;
  late String _description;
  late DateTime _incomeDate;
  late DateTime _selectedDate = DateTime.now(); // Initialize with today's date

  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return Center(
            child: CircularProgressIndicator(),
          );
        },
      );

      // Format the date in ISO 8601 format without the milliseconds part
      final formattedDate = '${_selectedDate.year.toString().padLeft(4, '0')}-'
          '${_selectedDate.month.toString().padLeft(2, '0')}-'
          '${_selectedDate.day.toString().padLeft(2, '0')}T00:00:00.000Z';

      final data = json.encode({
        'vehicle_id': widget.vehicle.id,
        'amount': _amount,
        'description': _description,
        'payment_date': formattedDate,
      });

      final response = await httpPost('api/create-income', data);
      Navigator.of(context).pop();
      if (response.statusCode == 201) {
        // Update total income in IncomeExpenseProvider after adding an income
        Provider.of<IncomeExpenseProvider>(context, listen: false)
            .fetchTotalIncome(widget.vehicle.id!);

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Income added successfully!')),
        );
        Navigator.pop(context); // Go back to the previous page after success
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to add income.')),
        );
      }
    }
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate:
          DateTime.now().subtract(Duration(days: 365)), // Up to one year ago
      lastDate: DateTime.now(), // Up to today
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
        title: Text('Add Income'),
        backgroundColor: Color(0xFF0D47A1), // Dark Blue
        iconTheme: IconThemeData(color: Colors.white),
        titleTextStyle: const TextStyle(color: Colors.white),
        // White back arrow
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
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
                    GestureDetector(
                      onTap: () => _selectDate(context),
                      child: AbsorbPointer(
                        child: TextFormField(
                          decoration: InputDecoration(
                            labelText: 'Income Date (YYYY-MM-DD)',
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
                              return 'Please select income date';
                            }
                            return null;
                          },
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: _submitForm,
                      style: ElevatedButton.styleFrom(
                        //primary: Color(0xFF009688), // Teal

                        backgroundColor: Color(0xFF009688)
                            .withOpacity(0.5), // Teal with 80% opacity
                        minimumSize: const Size(double.infinity,
                            50), // Full width button with height of 50
                        padding: const EdgeInsets.symmetric(
                            vertical: 15), // Padding for vertical spacing
                        textStyle: const TextStyle(fontSize: 18),
                        // padding: EdgeInsets.symmetric(vertical: 16.0),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                      ),
                      child: Text(
                        'Add Income',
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
