import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../providersState/incomeExpenseprovider.dart';
import '../models/income.dart';
import '../reusable/custom_drawer.dart';
import '../reusable/horizontalmenu.dart';
import '../reusable/http/shared_data.dart';

// class IncomeChartScreen extends StatefulWidget {
//   @override
//   _IncomeChartScreenState createState() => _IncomeChartScreenState();
// }

// class _IncomeChartScreenState extends State<IncomeChartScreen> {
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       Provider.of<IncomeExpenseProvider>(context, listen: false)
//           .fetchAllIncome();
//     });
//   }

//   @override
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Income Chart'),
//       ),
//       body: Consumer<IncomeExpenseProvider>(
//         builder: (context, incomeExpenseProvider, child) {
//           List<dynamic> currentYearIncomes = incomeExpenseProvider.incomes
//               .where((income) => income.paymentDate.year == DateTime.now().year)
//               .toList();

//           if (currentYearIncomes.isEmpty) {
//             return const Center(
//                 child: Text('No income data available for the current year.'));
//           } else {
//             Map<int, double> monthlyIncomes = {};
//             for (int month = 1; month <= 12; month++) {
//               monthlyIncomes[month] = 0.0; // Initialize all months to zero
//             }

//             for (var income in currentYearIncomes) {
//               int month = income.paymentDate.month;
//               if (monthlyIncomes.containsKey(month)) {
//                 monthlyIncomes[month] = monthlyIncomes[month]! + income.amount;
//               } else {
//                 monthlyIncomes[month] = income.amount;
//               }
//             }

//             return Padding(
//               padding: const EdgeInsets.all(16.0),
//               child: IncomeBarChart(monthlyIncomes: monthlyIncomes),
//             );
//           }
//         },
//       ),
//     );
//   }
// }

// class IncomeBarChart extends StatelessWidget {
//   final Map<int, double> monthlyIncomes;

//   IncomeBarChart({required this.monthlyIncomes});

//   @override
//   Widget build(BuildContext context) {
//     return BarChart(
//       BarChartData(
//         alignment: BarChartAlignment.spaceAround,
//         barGroups: List.generate(12, (index) {
//           int month = index + 1; // Months are 1-based
//           return BarChartGroupData(
//             x: month,
//             barRods: [
//               BarChartRodData(
//                 toY: monthlyIncomes[month]!,
//                 color: Colors.blue,
//               ),
//             ],
//           );
//         }),
//         borderData: FlBorderData(show: false),
//         titlesData: FlTitlesData(
//           leftTitles: AxisTitles(
//             sideTitles: SideTitles(showTitles: false),
//           ),
//           bottomTitles: AxisTitles(
//             sideTitles: SideTitles(
//               showTitles: true,
//               reservedSize: 40, // Adjust space for vertical labels
//               getTitlesWidget: (value, meta) {
//                 const style = TextStyle(
//                   fontSize: 14,
//                   fontWeight: FontWeight.bold,
//                 );
//                 String text;
//                 switch (value.toInt()) {
//                   case 1:
//                     text = 'Jan';
//                     break;
//                   case 2:
//                     text = 'Feb';
//                     break;
//                   case 3:
//                     text = 'Mar';
//                     break;
//                   case 4:
//                     text = 'Apr';
//                     break;
//                   case 5:
//                     text = 'May';
//                     break;
//                   case 6:
//                     text = 'Jun';
//                     break;
//                   case 7:
//                     text = 'Jul';
//                     break;
//                   case 8:
//                     text = 'Aug';
//                     break;
//                   case 9:
//                     text = 'Sep';
//                     break;
//                   case 10:
//                     text = 'Oct';
//                     break;
//                   case 11:
//                     text = 'Nov';
//                     break;
//                   case 12:
//                     text = 'Dec';
//                     break;
//                   default:
//                     text = '';
//                     break;
//                 }
//                 return SideTitleWidget(
//                   axisSide: meta.axisSide,
//                   child: RotatedBox(
//                     quarterTurns: 1, // Rotate the text vertically
//                     child: Text(text, style: style),
//                   ),
//                 );
//               },
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

class IncomeChartScreen extends StatefulWidget {
  @override
  _IncomeChartScreenState createState() => _IncomeChartScreenState();
}

class _IncomeChartScreenState extends State<IncomeChartScreen> {
  @override
  void initState() {
    super.initState();
    _fetchInitialData();
  }

  void _fetchInitialData() async {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<IncomeExpenseProvider>(context, listen: false)
          .fetchAllIncome()
          .then((_) {
        Provider.of<IncomeExpenseProvider>(context, listen: false)
            .fetchAllExpenses();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: Text('Income and Expense Chart'),
      // ),

      appBar: AppBar(
        title: const Center(child: Text('Dashboard')),
        backgroundColor: const Color(0xFF0D47A1),
        iconTheme: const IconThemeData(color: Colors.white),
        titleTextStyle: const TextStyle(color: Colors.white),
        automaticallyImplyLeading: false, // Dark Blue
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => logout(context),
          ),
        ],
      ),
      //drawer: CustomDrawer(),
      body: Column(
        children: [
          HorizontalMenu(),
          Expanded(
            child: Consumer<IncomeExpenseProvider>(
              builder: (context, incomeExpenseProvider, child) {
                List<dynamic> currentYearIncomes = incomeExpenseProvider.incomes
                    .where((income) =>
                        income.paymentDate.year == DateTime.now().year)
                    .toList();

                List<dynamic> currentYearExpenses = incomeExpenseProvider
                    .expenses
                    .where((expense) =>
                        expense.expenseDate.year == DateTime.now().year)
                    .toList();

                Map<int, double> monthlyIncomes = {};
                Map<int, double> monthlyExpenses = {};

                for (int month = 1; month <= 12; month++) {
                  monthlyIncomes[month] = 0.0;
                  monthlyExpenses[month] = 0.0;
                }

                for (var income in currentYearIncomes) {
                  int month = income.paymentDate.month;
                  if (monthlyIncomes.containsKey(month)) {
                    monthlyIncomes[month] =
                        monthlyIncomes[month]! + income.amount;
                  }
                }

                for (var expense in currentYearExpenses) {
                  int month = expense.expenseDate.month;
                  if (monthlyExpenses.containsKey(month)) {
                    monthlyExpenses[month] =
                        monthlyExpenses[month]! + expense.amount;
                  }
                }

                return Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Expanded(
                        child: IncomeExpenseBarChart(
                          monthlyIncomes: monthlyIncomes,
                          monthlyExpenses: monthlyExpenses,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class IncomeExpenseBarChart extends StatelessWidget {
  final Map<int, double> monthlyIncomes;
  final Map<int, double> monthlyExpenses;

  IncomeExpenseBarChart({
    required this.monthlyIncomes,
    required this.monthlyExpenses,
  });

  @override
  Widget build(BuildContext context) {
    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        barGroups: List.generate(12, (index) {
          int month = index + 1;
          return BarChartGroupData(
            x: month,
            barRods: [
              BarChartRodData(
                toY: monthlyIncomes[month]!,
                color: Colors.blue,
                width: 7,
              ),
              BarChartRodData(
                toY: monthlyExpenses[month]!,
                color: Colors.red,
                width: 7,
              ),
            ],
          );
        }),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          leftTitles: AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 40,
              getTitlesWidget: (value, meta) {
                const style = TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                );
                String text;
                switch (value.toInt()) {
                  case 1:
                    text = 'Jan';
                    break;
                  case 2:
                    text = 'Feb';
                    break;
                  case 3:
                    text = 'Mar';
                    break;
                  case 4:
                    text = 'Apr';
                    break;
                  case 5:
                    text = 'May';
                    break;
                  case 6:
                    text = 'Jun';
                    break;
                  case 7:
                    text = 'Jul';
                    break;
                  case 8:
                    text = 'Aug';
                    break;
                  case 9:
                    text = 'Sep';
                    break;
                  case 10:
                    text = 'Oct';
                    break;
                  case 11:
                    text = 'Nov';
                    break;
                  case 12:
                    text = 'Dec';
                    break;
                  default:
                    text = '';
                    break;
                }
                return SideTitleWidget(
                  axisSide: meta.axisSide,
                  child: RotatedBox(
                    quarterTurns: 1,
                    child: Text(text, style: style),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
