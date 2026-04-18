import 'package:flutter/material.dart';
import 'package:vehiclemanagement/pages/incomebarchart.dart';
import 'package:vehiclemanagement/pages/vehicle_page.dart';
import 'package:vehiclemanagement/pages/expensecat_page.dart';

class HorizontalMenu extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          MenuButton(
            icon: Icons.home,
            label: 'Dashboard',
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(
                builder: (context) => IncomeChartScreen(),
              ));
            },
          ),
          MenuButton(
            icon: Icons.business,
            label: 'Vehicles',
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(
                builder: (context) => VehiclePage(),
              ));
            },
          ),
          MenuButton(
            icon: Icons.people,
            label: 'Expense Category',
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(
                builder: (context) => ExpensecatPage(),
              ));
            },
          ),
          // Add more MenuButton widgets here if needed
        ],
      ),
    );
  }
}

class MenuButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  MenuButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          //primary: Colors.blue,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8.0),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
        ),
        onPressed: onTap,
        child: Column(
          children: [
            Icon(icon, color: Colors.teal),
            const SizedBox(width: 8.0),
            Text(
              label,
              style: const TextStyle(color: Colors.black),
            ),
          ],
        ),
      ),
    );
  }
}
