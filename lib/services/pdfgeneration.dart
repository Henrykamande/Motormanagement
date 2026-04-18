import 'package:flutter/material.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import '../models/expense.dart';
import '../models/income.dart';

class PdfGenerator {
  static Future<void> generatePdf(
      BuildContext context,
      List<dynamic> incomes,
      List<dynamic> expenses,
      String totalIncome,
      String totalExpenses,
      dynamic profit,
      String vehicleRegistration) async {
    final pdf = pw.Document();
    // Calculate total income, expenses, and profit

    pdf.addPage(
      pw.MultiPage(
        build: (pw.Context context) => [
          pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Text('Income and Expense Report',
                  style: pw.TextStyle(
                      fontSize: 24, fontWeight: pw.FontWeight.bold)),
              pw.SizedBox(height: 20),
              pw.Text('Incomes', style: pw.TextStyle(fontSize: 18)),
              pw.Table.fromTextArray(
                context: context,
                data: <List<String>>[
                  <String>['ID', 'Amount', 'Description', 'Date'],
                  ...incomes.map((income) => [
                        income.incomeId.toString(),
                        income.amount.toString(),
                        income.description!,
                        income.paymentDate.toString()
                      ]),
                ],
              ),
              pw.SizedBox(height: 20),
              pw.Text('Expenses', style: pw.TextStyle(fontSize: 18)),
              pw.Table.fromTextArray(
                context: context,
                data: <List<String>>[
                  <String>['ID', 'Amount', 'Description', 'Date'],
                  ...expenses.map((expense) => [
                        expense.expenseId.toString(),
                        expense.amount.toString(),
                        expense.description,
                        expense.expenseDate.toString()
                      ]),
                ],
              ),
              pw.SizedBox(height: 20),
              pw.Text('Summary', style: pw.TextStyle(fontSize: 18)),
              pw.Text('Total Income: KSH ${totalIncome}'),
              pw.Text('Total Expenses: KSH ${totalExpenses}'),
              pw.Text('Profit: KSH ${profit}'),
            ],
          ),
        ],
      ),
    );

    await Printing.layoutPdf(
        onLayout: (PdfPageFormat format) async => pdf.save());
  }
}
