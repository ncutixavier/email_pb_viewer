import 'package:flutter/material.dart';

// Small reusable widgets for verification status
class EmailVerificationRow extends StatelessWidget {
  final String label;
  final bool verified;

  const EmailVerificationRow({super.key,
    required this.label,
    required this.verified,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.titleSmall,
        ),
        const SizedBox(width: 8),
        Icon(
          verified ? Icons.verified : Icons.error,
          color: verified ? Colors.green : Colors.red,
          size: 18,
        ),
        const SizedBox(width: 4),
        Text(
          verified ? 'Verified' : 'Verification Failed',
          style: TextStyle(
            color: verified ? Colors.green : Colors.red,
          ),
        ),
      ],
    );
  }
}