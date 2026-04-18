class ExpenseCategory {
  final int categoryId;
  final String categoryName;

  ExpenseCategory({required this.categoryId, required this.categoryName});

  factory ExpenseCategory.fromJson(Map<String, dynamic> json) {
    return ExpenseCategory(
      categoryId: json['CategoryID'],
      categoryName: json['CategoryName'],
    );
  }
}
