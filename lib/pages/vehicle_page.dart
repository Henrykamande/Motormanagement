import 'package:flutter/material.dart';
import 'package:vehiclemanagement/reusable/horizontalmenu.dart';
import 'package:vehiclemanagement/reusable/themeColors.dart';
import 'package:vehiclemanagement/services/vehicle.dart';
import '../models/vehicle.dart';
import '../reusable/custom_drawer.dart';
import '../reusable/http/shared_data.dart';
import 'add_vehicle_page.dart';
import 'single_vehicle.dart';
import 'vehicleFormPage.dart';

class VehiclePage extends StatefulWidget {
  @override
  _VehiclePageState createState() => _VehiclePageState();
}

class _VehiclePageState extends State<VehiclePage> {
  dynamic _vehicles = []; // List to store existing vehicles

  @override
  void initState() {
    super.initState();
    // Replace with logic to fetch existing vehicles from API or local storage
    _vehicles = VehicleService().getvehicles();
  }

  void _refreshVehicles() {
    setState(() {
      _vehicles = VehicleService().getvehicles();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = appTheme;
    return Scaffold(
      appBar: AppBar(
        title: const Center(
            child: Text(
          'Vehicles',
          style: TextStyle(fontSize: 16),
        )),
        backgroundColor: const Color(0xFF0D47A1),
        iconTheme: const IconThemeData(color: Colors.white),
        titleTextStyle: const TextStyle(color: Colors.white), // Dark Blue
        automaticallyImplyLeading: false, // Dark Blue

        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => logout(context),
          ),
        ],
      ),
      //drawer: CustomDrawer(),
      body: SafeArea(
        child: Column(
          children: [
            HorizontalMenu(),
            Expanded(
              child: FutureBuilder<List<Vehicle>>(
                future: _vehicles,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                    return Center(child: Text('No vehicles available.'));
                  } else {
                    final vehicles = snapshot.data!;
                    return GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10.0,
                        mainAxisSpacing: 10.0,
                      ),
                      itemCount: vehicles.length,
                      itemBuilder: (context, index) {
                        final vehicle = vehicles[index];
                        return GestureDetector(
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) =>
                                    VehicleDetailPage(vehicle: vehicle),
                              ),
                            );
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: Color(0xFFF1F1F1), // Light Gray
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.5),
                                  spreadRadius: 2,
                                  blurRadius: 5,
                                  offset: Offset(0, 3),
                                ),
                              ],
                              borderRadius: BorderRadius.circular(15),
                              border: Border.all(
                                  color: Color(0xFF0D47A1),
                                  width: 2), // Dark Blue border
                            ),
                            margin: const EdgeInsets.all(8.0),
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  '${vehicle.make} ${vehicle.model}',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                    color: Color(
                                        0xFF333333), // Dark Gray text color
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    IconButton(
                                      icon: const Icon(
                                        Icons.view_agenda,
                                        color: Color(0xFF009688), // Teal
                                      ),
                                      onPressed: () async {
                                        final result =
                                            await Navigator.of(context).push(
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                VehicleDetailPage(
                                                    vehicle: vehicle),
                                          ),
                                        );
                                        // final result = await Navigator.of(context).push(
                                        //   MaterialPageRoute(
                                        //     builder: (context) =>
                                        //         VehicleFormPage(vehicle: vehicle),
                                        //   ),
                                        // );

                                        if (result == true) {
                                          _refreshVehicles();
                                        }
                                      },
                                    ),
                                    IconButton(
                                      icon: const Icon(
                                        Icons.edit,
                                        color: Color(0xFF009688), // Teal
                                      ),
                                      onPressed: () async {
                                        final result =
                                            await Navigator.of(context).push(
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                VehicleFormPage(
                                                    vehicle: vehicle),
                                          ),
                                        );

                                        if (result == true) {
                                          _refreshVehicles();
                                        }
                                      },
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Navigate to AddVehiclePage to add a new vehicle
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddVehiclePage()),
          );
        },
        backgroundColor: Color(0xFF009688), // Teal
        child: Icon(Icons.add),
      ),
    );
  }
}
