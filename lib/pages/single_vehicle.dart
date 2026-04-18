import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:vehiclemanagement/models/expense.dart';
import 'package:vehiclemanagement/reusable/totlalsContainer.dart';
import 'package:vehiclemanagement/services/pdfgeneration.dart';
import '../models/income.dart';
import '../models/vehicle.dart';
import '../providersState/incomeExpenseprovider.dart';
import '../reusable/http/httpRequest.dart';
import 'add_expense.dart';
import 'add_icome.dart';

class VehicleDetailPage extends StatefulWidget {
  final Vehicle vehicle;

  VehicleDetailPage({required this.vehicle});

  @override
  State<VehicleDetailPage> createState() => _VehicleDetailPageState();
}

class _VehicleDetailPageState extends State<VehicleDetailPage> {
  DateTimeRange? selectedDateRange;
  List<Expense> expenses = [];
  List<Income> incomes = [];
  DateTime? startDate;
  DateTime? endDate;
  var _totalProfit = 0.0;
  double _totalExpense = 0;

  @override
  void initState() {
    super.initState();
    _fetchInitialData();
  }

  void _fetchInitialData() {
    Provider.of<IncomeExpenseProvider>(context, listen: false)
        .fetchTotalExpense(
      widget.vehicle.id!,
    );
    Provider.of<IncomeExpenseProvider>(context, listen: false).fetchTotalIncome(
      widget.vehicle.id!,
    );
    Provider.of<IncomeExpenseProvider>(context, listen: false)
        .fetchExpenses(widget.vehicle.id!);
    Provider.of<IncomeExpenseProvider>(context, listen: false).fetchincome(
      widget.vehicle.id!,
    );
  }

  void _pickDateRange(BuildContext context) async {
    final DateTimeRange? picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
      initialDateRange: selectedDateRange,
    );

    if (picked != null && picked != selectedDateRange) {
      setState(() {
        selectedDateRange = picked;
        startDate = picked.start;
        endDate = picked.end;
      });
      // Fetch total expense here
      // Check if startDate is not null and endDate is not null
      if (startDate != null && endDate != null) {
        // Format dates in ISO 8601 format to send to backend
        String formattedStartDate = startDate!.toIso8601String();
        String formattedEndDate = endDate!.toIso8601String();

        // Call fetchTotalExpense with formatted dates
        Provider.of<IncomeExpenseProvider>(context, listen: false)
            .fetchTotalExpense(
          widget.vehicle.id!,
          startDate: formattedStartDate,
          endDate: formattedEndDate,
        );
        Provider.of<IncomeExpenseProvider>(context, listen: false)
            .fetchTotalIncome(widget.vehicle.id!,
                startDate: formattedStartDate, endDate: formattedEndDate);

        Provider.of<IncomeExpenseProvider>(context, listen: false)
            .fetchExpenses(widget.vehicle.id!,
                startDate: formattedStartDate, endDate: formattedEndDate);

        Provider.of<IncomeExpenseProvider>(context, listen: false).fetchincome(
            widget.vehicle.id!,
            startDate: formattedStartDate,
            endDate: formattedEndDate);

        setState(() {
          startDate = null;
          endDate = null;
        });
      }
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Fetch total expense here String
    if (startDate != null && endDate != null) {
      String formattedStartDate = startDate!.toIso8601String();
      String formattedEndDate = endDate!.toIso8601String();
      Provider.of<IncomeExpenseProvider>(context, listen: false)
          .fetchTotalExpense(widget.vehicle.id!,
              startDate: formattedStartDate, endDate: formattedEndDate);
      Provider.of<IncomeExpenseProvider>(context, listen: false)
          .fetchTotalIncome(widget.vehicle.id!,
              startDate: formattedStartDate, endDate: formattedEndDate);
      Provider.of<IncomeExpenseProvider>(context, listen: false).fetchExpenses(
          widget.vehicle.id!,
          startDate: formattedStartDate,
          endDate: formattedEndDate);

      Provider.of<IncomeExpenseProvider>(context, listen: false).fetchincome(
          widget.vehicle.id!,
          startDate: formattedStartDate,
          endDate: formattedEndDate);
    }
  }

  @override
  Widget build(BuildContext context) {
    final double deviceWidth = MediaQuery.of(context).size.width;
    String dateRangeText = selectedDateRange == null
        ? 'Select Date Range'
        : '${DateFormat.yMMMd().format(selectedDateRange!.start)} - ${DateFormat.yMMMd().format(selectedDateRange!.end)}';
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text('${widget.vehicle.make} Details'),
          backgroundColor: Color(0xFF0D47A1),
          iconTheme: IconThemeData(color: Colors.white),
          titleTextStyle: const TextStyle(color: Colors.white),
        ),
        body: SafeArea(
          child: Stack(
            children: [
              const SizedBox(
                height: 58,
              ),
              Padding(
                padding: const EdgeInsets.only(top: 20),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      AddExpensePage(vehicle: widget.vehicle),
                                ),
                              );
                            },
                            child: Row(
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.money_off,
                                      color: Color(0xFFFF5722)),
                                  onPressed: () {
                                    // Navigator.push(
                                    //   context,
                                    //   MaterialPageRoute(
                                    //     builder: (context) => AddExpensePage(
                                    //         vehicle: widget.vehicle),
                                    //   ),
                                    // );
                                  },
                                  tooltip: 'Add Expense',
                                ),
                                const SizedBox(width: 5),
                                const Text(
                                  "Add Expense",
                                  style: TextStyle(
                                    color: Color(0xFFFF5722),
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      AddIncomePage(vehicle: widget.vehicle),
                                ),
                              );
                            },
                            child: Row(
                              children: [
                                IconButton(
                                  icon: Icon(Icons.monetization_on,
                                      color: Color(0xFF4CAF50)),
                                  onPressed: () {
                                    // Navigator.push(
                                    //   context,
                                    //   MaterialPageRoute(
                                    //     builder: (context) => AddIncomePage(
                                    //         vehicle: widget.vehicle),
                                    //   ),
                                    // );
                                  },
                                  tooltip: 'Add Income',
                                ),
                                const SizedBox(width: 5),
                                const Text(
                                  "Add Income",
                                  style: TextStyle(
                                    color: Color(0xFF4CAF50),
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20.0, vertical: 20.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              dateRangeText,
                              style: TextStyle(
                                fontSize: 16,
                                color: Color(0xFF333333),
                              ),
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () => _pickDateRange(context),
                            child: Text('Pick Date Range'),
                            style: ElevatedButton.styleFrom(
                                //primary: Color(0xFF009688),
                                ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: TabBarView(
                        children: [
                          _buildDetailsTab(deviceWidth),
                          _buildIncomeTab(),
                          _buildExpenseTab(expenses),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Align(
                alignment: Alignment.bottomLeft,
                child: Container(
                  color: Color(0xFFF1F1F1),
                  child: const TabBar(
                    tabs: [
                      Tab(text: 'Details'),
                      Tab(text: 'Income'),
                      Tab(text: 'Expense'),
                    ],
                    indicatorColor: Color(0xFF009688),
                    labelColor: Color(0xFF0D47A1),
                    unselectedLabelColor: Color(0xFF333333),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailsTab(double deviceWidth) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: [
              const SizedBox(
                width: 8,
                height: 40,
              ),
              Consumer<IncomeExpenseProvider>(
                builder: (context, incomeProvider, child) {
                  return Totals(
                    totalValue: incomeProvider.totalIncome.toStringAsFixed(2),
                    contianerWidth: deviceWidth * 0.4,
                    contianerHeight: 150.0,
                    textValue: "Total Income",
                    textColor: Color(0xFF0D47A1), // Primary Color (Dark Blue)
                    backColor:
                        Color(0xFFE3F2FD), // Lightened version of Primary Color
                  );
                },
              ),
              const SizedBox(width: 30),
              Consumer<IncomeExpenseProvider>(
                builder: (context, expenseProvider, child) {
                  return Totals(
                    totalValue: expenseProvider.totalExpense.toStringAsFixed(2),
                    contianerWidth: deviceWidth * 0.4,
                    contianerHeight: 150,
                    textValue: "Total Expense",
                    textColor: Color(0xFF009688), // Accent Color (Teal)
                    backColor:
                        Color(0xFFE0F2F1), // Lightened version of Accent Color
                  );
                },
              )
            ],
          ),
          const SizedBox(height: 40),
          Consumer<IncomeExpenseProvider>(
            builder: (context, incomeExpenseProvider, child) {
              _totalProfit = incomeExpenseProvider.totalIncome -
                  incomeExpenseProvider.totalExpense;

              return Totals(
                totalValue: _totalProfit.toStringAsFixed(2),
                contianerWidth: deviceWidth,
                contianerHeight: 70,
                textValue: "Profit",
                textColor: Color(0xFF333333), // Text Color (Dark Gray)
                backColor: Color(0xFFF1F1F1), // Secondary Color (Light Gray)
              );
            },
          ),
          Consumer<IncomeExpenseProvider>(
            builder: (context, incomeExpenseProvider, child) {
              return SizedBox(
                width: double.infinity,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 40.0),
                  child: ElevatedButton(
                    onPressed: () {
                      PdfGenerator.generatePdf(
                        context,
                        incomeExpenseProvider.incomes,
                        incomeExpenseProvider.expenses,
                        incomeExpenseProvider.totalIncome.toString(),
                        incomeExpenseProvider.totalExpense.toString(),
                        _totalProfit.toString(),
                        widget.vehicle.registrationNumber,
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF009688)
                          .withOpacity(0.5), // Teal with 80% opacity
                      minimumSize: const Size(double.infinity,
                          50), // Full width button with height of 50
                      padding: const EdgeInsets.symmetric(
                          vertical: 15), // Padding for vertical spacing
                      textStyle: const TextStyle(
                          fontSize: 18), // Text style with font size 18
                    ),
                    child: const Text(
                      'Generate Report',
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              );
            },
          )
        ],
      ),
    );
  }

  Widget _buildIncomeTab() {
    return Consumer<IncomeExpenseProvider>(
      builder: (context, incomeExpenseProvider, child) {
        final List<dynamic> incomes = incomeExpenseProvider.incomes;

        return ListView.builder(
          itemCount: incomes.length,
          itemBuilder: (context, index) {
            final income = incomes[index];
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Card(
                child: ListTile(
                  title: Text(
                    'Income Type: ${income.description}',
                    style: TextStyle(color: Color(0xFF333333)),
                  ),
                  subtitle: Text(
                    'Amount: ${income.amount}',
                    style: TextStyle(color: Color(0xFF333333)),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildExpenseTab(List<Expense> expenses) {
    return Consumer<IncomeExpenseProvider>(
      builder: (context, incomeExpenseProvider, child) {
        final List<dynamic> expenses = incomeExpenseProvider.expenses;
        return ListView.builder(
          itemCount: expenses.length,
          itemBuilder: (context, index) {
            final expense = expenses[index];
            return Padding(
              padding: const EdgeInsets.all(8.0),
              child: Card(
                child: ListTile(
                  title: Text(
                    'Expense Type: ${expense.description}',
                    style: TextStyle(color: Color(0xFF333333)),
                  ),
                  subtitle: Text(
                    'Amount: ${expense.amount}',
                    style: TextStyle(color: Color(0xFF333333)),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
