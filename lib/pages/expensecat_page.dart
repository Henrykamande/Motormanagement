// import 'package:flutter/material.dart';

// import 'package:flutter/material.dart';
// import '../services/expense_category.dart';
// import 'add_expense_category_page.dart';
// import '../models/expense_category.dart';

// class ExpensecatPage extends StatefulWidget {
//   @override
//   _ExpensecatPageState createState() => _ExpensecatPageState();
// }

// class _ExpensecatPageState extends State<ExpensecatPage> {
//   late dynamic _categoriesFuture;

//   @override
//   void initState() {
//     super.initState();
//     _categoriesFuture = ExpenseCategoryService().getExpenseCategories();
//   }

//   void _refreshCategories() {
//     setState(() {
//       _categoriesFuture = ExpenseCategoryService().getExpenseCategories();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Expense Categories'),
//       ),
//       body: FutureBuilder<List<ExpenseCategory>>(
//         future: _categoriesFuture,
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return Center(child: CircularProgressIndicator());
//           } else if (snapshot.hasError) {
//             return Center(child: Text('Error: ${snapshot.error}'));
//           } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
//             return Center(child: Text('No expense categories available.'));
//           } else {
//             final categories = snapshot.data!;
//             return ListView.builder(
//               itemCount: categories.length,
//               itemBuilder: (context, index) {
//                 final category = categories[index];
//                 return ListTile(
//                   title: Text(category.categoryName),
//                 );
//               },
//             );
//           }
//         },
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () async {
//           final result = await Navigator.of(context).push(
//             MaterialPageRoute(
//               builder: (context) => AddExpenseCategoryPage(),
//             ),
//           );

//           if (result == true) {
//             _refreshCategories();
//           }
//         },
//         child: Icon(Icons.add),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:vehiclemanagement/reusable/themeColors.dart';
import '../services/expense_category.dart';
import 'add_expense_category_page.dart';
import '../models/expense_category.dart';

class ExpensecatPage extends StatefulWidget {
  @override
  _ExpensecatPageState createState() => _ExpensecatPageState();
}

class _ExpensecatPageState extends State<ExpensecatPage> {
  late Future<List<ExpenseCategory>> _categoriesFuture;

  @override
  void initState() {
    super.initState();
    _categoriesFuture = ExpenseCategoryService().getExpenseCategories();
  }

  void _refreshCategories() {
    setState(() {
      _categoriesFuture = ExpenseCategoryService().getExpenseCategories();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = appTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Expense Categories'),
        backgroundColor: theme.colorScheme.primary, // Dark Blue
        iconTheme: IconThemeData(color: theme.colorScheme.onPrimary), // White
        titleTextStyle: theme.textTheme.headlineSmall?.copyWith(
          color: theme.colorScheme.onPrimary,
        ),
      ),
      body: FutureBuilder<List<ExpenseCategory>>(
        future: _categoriesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(
                child: Text('Error: ${snapshot.error}',
                    style: TextStyle(color: theme.colorScheme.error)));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('No expense categories available.'));
          } else {
            final categories = snapshot.data!;
            return ListView.builder(
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                return Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: ListTile(
                    title: Text(category.categoryName,
                        style: TextStyle(
                            color: theme.colorScheme.onSurface)), // Text color
                    tileColor: theme
                        .colorScheme.surface, // Background color of ListTile
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                      side: BorderSide(
                          color: theme.colorScheme.primary,
                          width: 1), // Border color
                    ),
                  ),
                );
              },
            );
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.of(context).push(
            MaterialPageRoute(
              builder: (context) => AddExpenseCategoryPage(),
            ),
          );

          if (result == true) {
            _refreshCategories();
          }
        },
        backgroundColor: theme.colorScheme.secondary, // Teal
        child: Icon(Icons.add, color: theme.colorScheme.onSecondary), // White
      ),
    );
  }
}
