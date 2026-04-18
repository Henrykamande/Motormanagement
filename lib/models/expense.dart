class Expense {
  final int expenseId;
  final int vehicleId;
  final int categoryId;
  final double amount;
  final String description;
  final String receipt;
  final DateTime expenseDate;

  Expense({
    required this.expenseId,
    required this.vehicleId,
    required this.categoryId,
    required this.amount,
    required this.description,
    required this.receipt,
    required this.expenseDate,
  });

  factory Expense.fromJson(Map<String, dynamic> json) {
    return Expense(
      expenseId: json['expense_id'],
      vehicleId: json['vehicle_id'],
      categoryId: json['category_id'],
      amount: json['amount'].toDouble(),
      description: json['description'],
      receipt: json['receipt'],
      expenseDate: DateTime.parse(json['expense_date']),
    );
  }
}
