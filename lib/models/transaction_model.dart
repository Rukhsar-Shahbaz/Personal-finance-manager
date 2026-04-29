enum TransactionType { income, expense }

enum TransactionCategory {
  salary,
  food,
  transport,
  shopping,
  health,
  entertainment,
  utilities,
  other,
}

class TransactionModel {
  final String id;
  final String title;
  final double amount;
  final TransactionType type;
  final TransactionCategory category;
  final DateTime date;
  final String? note;

  TransactionModel({
    required this.id,
    required this.title,
    required this.amount,
    required this.type,
    required this.category,
    required this.date,
    this.note,
  });

  bool get isIncome => type == TransactionType.income;
}
