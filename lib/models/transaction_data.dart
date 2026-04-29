import 'transaction_model.dart';

class TransactionData {
  static final List<TransactionModel> transactions = [
    TransactionModel(
      id: '1',
      title: 'Monthly Salary',
      amount: 4000.00,
      type: TransactionType.income,
      category: TransactionCategory.salary,
      date: DateTime(2026, 4, 30),
      note: 'April salary',
    ),
    TransactionModel(
      id: '2',
      title: 'Groceries',
      amount: 120.50,
      type: TransactionType.expense,
      category: TransactionCategory.food,
      date: DateTime(2026, 4, 28),
    ),
    TransactionModel(
      id: '3',
      title: 'Netflix',
      amount: 15.99,
      type: TransactionType.expense,
      category: TransactionCategory.entertainment,
      date: DateTime(2026, 4, 27),
    ),
    TransactionModel(
      id: '4',
      title: 'Freelance Project',
      amount: 850.00,
      type: TransactionType.income,
      category: TransactionCategory.other,
      date: DateTime(2026, 4, 25),
      note: 'Web design project',
    ),
    TransactionModel(
      id: '5',
      title: 'Electricity Bill',
      amount: 75.00,
      type: TransactionType.expense,
      category: TransactionCategory.utilities,
      date: DateTime(2026, 4, 24),
    ),
    TransactionModel(
      id: '6',
      title: 'Uber Ride',
      amount: 22.00,
      type: TransactionType.expense,
      category: TransactionCategory.transport,
      date: DateTime(2026, 4, 23),
    ),
    TransactionModel(
      id: '7',
      title: 'Gym Membership',
      amount: 45.00,
      type: TransactionType.expense,
      category: TransactionCategory.health,
      date: DateTime(2026, 4, 22),
    ),
    TransactionModel(
      id: '8',
      title: 'Online Shopping',
      amount: 199.99,
      type: TransactionType.expense,
      category: TransactionCategory.shopping,
      date: DateTime(2026, 4, 20),
    ),
    TransactionModel(
      id: '9',
      title: 'Bonus',
      amount: 500.00,
      type: TransactionType.income,
      category: TransactionCategory.salary,
      date: DateTime(2026, 4, 18),
    ),
    TransactionModel(
      id: '10',
      title: 'Restaurant',
      amount: 55.00,
      type: TransactionType.expense,
      category: TransactionCategory.food,
      date: DateTime(2026, 4, 17),
    ),
  ];

  static double get totalIncome => transactions
      .where((t) => t.isIncome)
      .fold(0, (sum, t) => sum + t.amount);

  static double get totalExpense => transactions
      .where((t) => !t.isIncome)
      .fold(0, (sum, t) => sum + t.amount);

  static double get totalBalance => totalIncome - totalExpense;
}
