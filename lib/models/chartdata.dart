class ChartData {
  final DateTime date;
  final double value;

  ChartData(this.date, this.value);
}

final List<ChartData> incomeData = [
  ChartData(DateTime(2024, 1, 1), 1500),
  ChartData(DateTime(2024, 2, 1), 2000),
  ChartData(DateTime(2024, 3, 1), 1700),
  // Add more data points here
];

final List<ChartData> expenseData = [
  ChartData(DateTime(2024, 1, 1), 500),
  ChartData(DateTime(2024, 2, 1), 600),
  ChartData(DateTime(2024, 3, 1), 550),
  // Add more data points here
];
