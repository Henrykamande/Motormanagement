import 'package:flutter/material.dart';
import 'package:vehiclemanagement/reusable/horizontalmenu.dart';
import '../models/vehicle.dart';
import '../services/vehicle.dart';

class VehicleFormPage extends StatefulWidget {
  final Vehicle? vehicle;

  VehicleFormPage({this.vehicle});

  @override
  _VehicleFormPageState createState() => _VehicleFormPageState();
}

class _VehicleFormPageState extends State<VehicleFormPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _makeController;
  late TextEditingController _modelController;
  late TextEditingController _yearController;
  late TextEditingController _regNumberController;
  late TextEditingController _capacityController;
  late int? vehicleid;

  @override
  void initState() {
    super.initState();
    _makeController = TextEditingController(text: widget.vehicle?.make);
    _modelController = TextEditingController(text: widget.vehicle?.model);
    _yearController =
        TextEditingController(text: widget.vehicle?.year.toString());
    _regNumberController =
        TextEditingController(text: widget.vehicle?.registrationNumber);
    _capacityController =
        TextEditingController(text: widget.vehicle?.capacity.toString());
    vehicleid = widget.vehicle?.id;
  }

  @override
  void dispose() {
    _makeController.dispose();
    _modelController.dispose();
    _yearController.dispose();
    _regNumberController.dispose();
    _capacityController.dispose();
    super.dispose();
  }

  Future<void> _saveVehicle() async {
    print(widget.vehicle?.id);
    if (_formKey.currentState!.validate()) {
      final make = _makeController.text;
      final model = _modelController.text;
      final year = int.parse(_yearController.text);
      final regNumber = _regNumberController.text;
      final capacity = int.parse(_capacityController.text);
      final vehicleId = widget.vehicle!.id;

      if (widget.vehicle == null) {
        // Create a new vehicle
        await VehicleService()
            .createVehicle(make, model, year, regNumber, capacity);
      } else {
        // Update existing vehicle
        await VehicleService()
            .updateVehicle(vehicleId, make, model, year, regNumber, capacity);
      }

      Navigator.of(context).pop(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            Text(widget.vehicle == null ? 'Create Vehicle' : 'Update Vehicle'),
        backgroundColor: Color(0xFF0D47A1), // Dark Blue
        iconTheme: IconThemeData(color: Colors.white),
        titleTextStyle: const TextStyle(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 48),
        child: Column(
          children: [
            widget.vehicle == null ? const Text("") : HorizontalMenu(),
            Expanded(
              child: Form(
                key: _formKey,
                child: ListView(
                  children: <Widget>[
                    TextFormField(
                      controller: _makeController,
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
                        if (value == null || value.isEmpty) {
                          return 'Please enter the make';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 16.0),
                    TextFormField(
                      controller: _modelController,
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
                        if (value == null || value.isEmpty) {
                          return 'Please enter the model';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 16.0),
                    TextFormField(
                      controller: _yearController,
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
                        if (value == null || value.isEmpty) {
                          return 'Please enter the year';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 16.0),
                    TextFormField(
                      controller: _regNumberController,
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
                        if (value == null || value.isEmpty) {
                          return 'Please enter the registration number';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 16.0),
                    TextFormField(
                      controller: _capacityController,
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
                        if (value == null || value.isEmpty) {
                          return 'Please enter the capacity';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 24.0),
                    Center(
                      child: ElevatedButton(
                        onPressed: _saveVehicle,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF009688)
                              .withOpacity(0.8), // Teal with 80% opacity
                          minimumSize: const Size(double.infinity,
                              50), // Full width button with height of 50
                          padding: const EdgeInsets.symmetric(
                              vertical: 15), // Padding for vertical spacing
                          textStyle: const TextStyle(fontSize: 18),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                        ),
                        child: Text(
                            widget.vehicle == null ? 'Create' : 'Update',
                            style:
                                TextStyle(color: Colors.white, fontSize: 16.0)),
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
