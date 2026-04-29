import 'package:flutter/material.dart';

class AuthHeader extends StatelessWidget {
  final String title;
  final String? description; // Isay optional (?) kr dia

  const AuthHeader({
    super.key,
    required this.title,
    this.description, // Description dena zaroori nahi rha ab
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 28, // Font size thora adjust kia
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        // Agar description di jaye tabhi SizedBox aur Text nazar ayein
        if (description != null) ...[
          const SizedBox(height: 10),
          Text(
            description!,
            style: const TextStyle(fontSize: 14, color: Colors.black54),
          ),
        ],
      ],
    );
  }
}