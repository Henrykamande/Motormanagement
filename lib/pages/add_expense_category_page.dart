// // import 'package:flutter/material.dart';
// // import '../services/expense_category.dart';

// // class AddExpenseCategoryPage extends StatefulWidget {
// //   @override
// //   _AddExpenseCategoryPageState createState() => _AddExpenseCategoryPageState();
// // }

// // class _AddExpenseCategoryPageState extends State<AddExpenseCategoryPage> {
// //   final TextEditingController _controller = TextEditingController();
// //   bool _isLoading = false;

// //   void _addCategory() async {
// //     final name = _controller.text.trim();
// //     if (name.isEmpty) return;

// //     setState(() {
// //       _isLoading = true;
// //     });

// //     try {
// //       await ExpenseCategoryService().createExpenseCategory(name);
// //       Navigator.of(context).pop(true);
// //     } catch (error) {
// //       ScaffoldMessenger.of(context).showSnackBar(
// //         SnackBar(content: Text('Failed to add category')),
// //       );
// //     } finally {
// //       setState(() {
// //         _isLoading = false;
// //       });
// //     }
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text('Add Expense Category'),
// //       ),
// //       body: Padding(
// //         padding: const EdgeInsets.all(16.0),
// //         child: Column(
// //           children: [
// //             TextField(
// //               controller: _controller,
// //               decoration: InputDecoration(labelText: 'Category Name'),
// //             ),
// //             const SizedBox(height: 20),
// //             _isLoading
// //                 ? CircularProgressIndicator()
// //                 : ElevatedButton(
// //                     onPressed: _addCategory,
// //                     child: Text('Add Category'),
// //                   ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }

// import 'package:flutter/material.dart';
// import '../services/expense_category.dart';

// class AddExpenseCategoryPage extends StatefulWidget {
//   @override
//   _AddExpenseCategoryPageState createState() => _AddExpenseCategoryPageState();
// }

// class _AddExpenseCategoryPageState extends State<AddExpenseCategoryPage> {
//   final TextEditingController _controller = TextEditingController();
//   final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
//   bool _isLoading = false;

//   void _addCategory() async {
//     if (!_formKey.currentState!.validate()) return;

//     final name = _controller.text.trim();

//     setState(() {
//       _isLoading = true;
//     });

//     try {
//       await ExpenseCategoryService().createExpenseCategory(name);
//       Navigator.of(context).pop(true);
//     } catch (error) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Failed to add category: ${error.toString()}')),
//       );
//     } finally {
//       setState(() {
//         _isLoading = false;
//       });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Add Expense Category'),
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               TextFormField(
//                 controller: _controller,
//                 decoration: InputDecoration(
//                   labelText: 'Category Name',
//                   border: OutlineInputBorder(),
//                 ),
//                 validator: (value) {
//                   if (value == null || value.trim().isEmpty) {
//                     return 'Please enter a category name';
//                   }
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 20),
//               _isLoading
//                   ? Center(child: CircularProgressIndicator())
//                   : ElevatedButton(
//                       onPressed: _addCategory,
//                       child: Text('Add Category'),
//                     ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:vehiclemanagement/reusable/horizontalmenu.dart';
import 'package:vehiclemanagement/reusable/themeColors.dart';
import '../services/expense_category.dart';

class AddExpenseCategoryPage extends StatefulWidget {
  @override
  _AddExpenseCategoryPageState createState() => _AddExpenseCategoryPageState();
}

class _AddExpenseCategoryPageState extends State<AddExpenseCategoryPage> {
  final TextEditingController _controller = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _isLoading = false;

  void _addCategory() async {
    if (!_formKey.currentState!.validate()) return;

    final name = _controller.text.trim();

    setState(() {
      _isLoading = true;
    });

    try {
      await ExpenseCategoryService().createExpenseCategory(name);
      Navigator.of(context).pop(true);
    } catch (error) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to add category: ${error.toString()}')),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = appTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Expense Category'),
        backgroundColor: theme.colorScheme.primary,
        iconTheme: IconThemeData(color: theme.colorScheme.onPrimary),
        titleTextStyle: theme.textTheme.headlineSmall?.copyWith(
          color: theme.colorScheme.onPrimary,
        ),
      ),
      body: Column(
        children: [
          HorizontalMenu(),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextFormField(
                    controller: _controller,
                    decoration: InputDecoration(
                      labelText: 'Category Name',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter a category name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 20),
                  _isLoading
                      ? Center(child: CircularProgressIndicator())
                      : ElevatedButton(
                          onPressed: _addCategory,
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                theme.colorScheme.secondary, // Teal
                            // White
                          ),
                          child: const Text(
                            'Add Category',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
