// custom_drawer.dart
import 'package:flutter/material.dart';
import 'package:vehiclemanagement/pages/incomebarchart.dart';
import '../pages/vehicle_page.dart';
import '../pages/expensecat_page.dart';

class CustomDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.blue,
            ),
            child: Text(
              'Menu',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
              ),
            ),
          ),
          ListTile(
            leading: Icon(Icons.home),
            title: Text('Dashboard'),
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(
                builder: (context) => IncomeChartScreen(),
              ));
            },
          ),
          ListTile(
            leading: Icon(Icons.business),
            title: Text('Vehicles'),
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(
                builder: (context) => VehiclePage(),
              ));
            },
          ),
          ListTile(
            leading: Icon(Icons.people),
            title: Text('Expense Category'),
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(
                builder: (context) => ExpensecatPage(),
              ));
            },
          ),
        ],
      ),
    );
  }
}
