import 'package:flutter/material.dart';

class StatCard extends StatelessWidget {
  final String label, amount;
  final bool isIncome;

  const StatCard({
    super.key,
    required this.label,
    required this.amount,
    required this.isIncome,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: isIncome ? CrossAxisAlignment.start : CrossAxisAlignment.end,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              isIncome ? Icons.arrow_outward : Icons.south_west,
              color: Colors.white,
              size: 16,
            ),
            Text(" $label", style: const TextStyle(color: Colors.white, fontSize: 12)),
          ],
        ),
        Text(
          amount,
          style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}