import 'package:flutter/material.dart';

class OtpField extends StatelessWidget {
  final String? value; // Isay optional kr dia
  const OtpField({super.key, this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50, // Size thora barha dia taky design k mutabiq ho
      width: 50,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: const Color(0xFF00D39D), // Border color
          width: 2.5,
        ),
      ),
      child: Text(
        value ?? "",
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
    );
  }
}