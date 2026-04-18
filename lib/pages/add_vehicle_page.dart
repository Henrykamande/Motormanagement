import 'package:flutter/material.dart';
import 'package:vehiclemanagement/models/vehicle.dart';
import 'package:vehiclemanagement/services/vehicle.dart';

class AddVehiclePage extends StatefulWidget {
  @override
  _AddVehiclePageState createState() => _AddVehiclePageState();
}

class _AddVehiclePageState extends State<AddVehiclePage> {
  TextEditingController makeController = TextEditingController();
  TextEditingController modelController = TextEditingController();
  TextEditingController yearController = TextEditingController();
  TextEditingController regNumberController = TextEditingController();
  TextEditingController capacityController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  bool _isLoading = false;

  void _addVehicle(Vehicle newVehicle) async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      final make = newVehicle.make;
      final model = newVehicle.model;
      final year = newVehicle.year;
      final regNumber = newVehicle.registrationNumber;
      final capacity = newVehicle.capacity;

      setState(() {
        _isLoading = true;
      });

      try {
        await VehicleService()
            .createVehicle(make, model, year, regNumber, capacity);
        Navigator.of(context).pop(true);
      } catch (error) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to add vehicle.')),
        );
      } finally {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Vehicle'),
        backgroundColor: Color(0xFF0D47A1), // Dark Blue
        iconTheme: IconThemeData(color: Colors.white),
        titleTextStyle: const TextStyle(color: Colors.white),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 48.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFormField(
                    controller: makeController,
                    decoration: InputDecoration(
                      labelText: 'Make',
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
                        return 'Please enter the make of the vehicle';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16.0),
                  TextFormField(
                    controller: modelController,
                    decoration: InputDecoration(
                      labelText: 'Model',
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
                        return 'Please enter the model of the vehicle';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16.0),
                  TextFormField(
                    controller: yearController,
                    decoration: InputDecoration(
                      labelText: 'Year',
                      fillColor: Color(0xFFF1F1F1), // Light Gray
                      filled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 12.0, vertical: 16.0),
                    ),
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'Please enter the year of the vehicle';
                      }
                      if (int.tryParse(value) == null) {
                        return 'Please enter a valid year';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16.0),
                  TextFormField(
                    controller: regNumberController,
                    decoration: InputDecoration(
                      labelText: 'Registration Number',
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
                        return 'Please enter the registration number';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16.0),
                  TextFormField(
                    controller: capacityController,
                    decoration: InputDecoration(
                      labelText: 'Capacity',
                      fillColor: Color(0xFFF1F1F1), // Light Gray
                      filled: true,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.0),
                      ),
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 12.0, vertical: 16.0),
                    ),
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return 'Please enter the capacity of the vehicle';
                      }
                      if (int.tryParse(value) == null) {
                        return 'Please enter a valid capacity';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 24.0),
                  Center(
                    child: ElevatedButton(
                      onPressed: _isLoading
                          ? null
                          : () {
                              if (_formKey.currentState!.validate()) {
                                // Create a new Vehicle object and pass it back to VehiclePage
                                Vehicle newVehicle = Vehicle(
                                  make: makeController.text,
                                  model: modelController.text,
                                  year: int.parse(yearController.text),
                                  registrationNumber: regNumberController.text,
                                  capacity: int.parse(capacityController.text),
                                  ownerId:
                                      3, // Replace with actual logged-in user id
                                );
                                _addVehicle(newVehicle);
                              }
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF009688)
                            .withOpacity(0.5), // Teal with 80% opacity
                        minimumSize: const Size(double.infinity,
                            50), // Full width button with height of 50
                        padding: const EdgeInsets.symmetric(
                            vertical: 15), // Padding for vertical spacing
                        textStyle: const TextStyle(fontSize: 18),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                      ),
                      child: _isLoading
                          ? CircularProgressIndicator(
                              color: Colors.white,
                            )
                          : Text(
                              'Save Vehicle',
                              style: TextStyle(
                                  color: Colors.white, fontSize: 16.0),
                            ),
                    ),
                  ),
                  SizedBox(height: 16.0),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
