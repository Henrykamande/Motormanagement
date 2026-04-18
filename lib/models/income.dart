class Income {
  final int incomeId;
  final int vehicleId;
  final double amount;
  final DateTime paymentDate;
  final String? status;
  final String? description;

  Income({
    required this.incomeId,
    required this.vehicleId,
    required this.amount,
    required this.paymentDate,
    this.status,
    this.description,
  });

  // Factory constructor to create an Income instance from a map
  factory Income.fromJson(Map<String, dynamic> map) {
    return Income(
      incomeId: map['income_id'] as int,
      vehicleId: map['vehicle_id'] as int,
      amount: (map['amount'] as num).toDouble(),
      paymentDate: DateTime.parse(map['payment_date'] as String),
      status: map['status'] as String,
      description: map['description'] as String?,
    );
  }

  // Method to convert an Income instance to a map
  Map<String, dynamic> toMap() {
    return {
      'income_id': incomeId,
      'vehicle_id': vehicleId,
      'amount': amount,
      'payment_date': paymentDate.toIso8601String(),
      'status': status,
      'description': description,
    };
  }
}
