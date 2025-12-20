
import 'package:flutter/material.dart';

// Overall verification indicator
class OverallVerification extends StatelessWidget {
  final bool verified;

  const OverallVerification(this.verified, {super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          verified ? Icons.lock : Icons.warning,
          color: verified ? Colors.green : Colors.red,
        ),
        const SizedBox(width: 8),
        Text(
          verified ? 'Email integrity verified' : 'Email integrity compromised',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: verified ? Colors.green : Colors.red,
          ),
        ),
      ],
    );
  }
}
