import 'package:flutter/material.dart';
import '../models/transaction_model.dart';

class CategoryHelper {
  static IconData getIcon(TransactionCategory category) {
    switch (category) {
      case TransactionCategory.salary:
        return Icons.account_balance_wallet;
      case TransactionCategory.food:
        return Icons.restaurant;
      case TransactionCategory.transport:
        return Icons.directions_car;
      case TransactionCategory.shopping:
        return Icons.shopping_bag;
      case TransactionCategory.health:
        return Icons.favorite;
      case TransactionCategory.entertainment:
        return Icons.movie;
      case TransactionCategory.utilities:
        return Icons.bolt;
      case TransactionCategory.other:
        return Icons.category;
    }
  }

  static Color getColor(TransactionCategory category) {
    switch (category) {
      case TransactionCategory.salary:
        return const Color(0xFF4CAF50);
      case TransactionCategory.food:
        return const Color(0xFFFF9800);
      case TransactionCategory.transport:
        return const Color(0xFF2196F3);
      case TransactionCategory.shopping:
        return const Color(0xFF9C27B0);
      case TransactionCategory.health:
        return const Color(0xFFE91E63);
      case TransactionCategory.entertainment:
        return const Color(0xFF00BCD4);
      case TransactionCategory.utilities:
        return const Color(0xFFFF5722);
      case TransactionCategory.other:
        return const Color(0xFF607D8B);
    }
  }

  static String getName(TransactionCategory category) {
    switch (category) {
      case TransactionCategory.salary:
        return 'Salary';
      case TransactionCategory.food:
        return 'Food';
      case TransactionCategory.transport:
        return 'Transport';
      case TransactionCategory.shopping:
        return 'Shopping';
      case TransactionCategory.health:
        return 'Health';
      case TransactionCategory.entertainment:
        return 'Entertainment';
      case TransactionCategory.utilities:
        return 'Utilities';
      case TransactionCategory.other:
        return 'Other';
    }
  }
}
