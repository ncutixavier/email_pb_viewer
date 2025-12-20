import 'package:email_pb_viewer/layouts/app_custom_layout.dart';
import 'package:email_pb_viewer/provider/email_provider.dart';
import 'package:email_pb_viewer/widgets/email_verification_row.dart';
import 'package:email_pb_viewer/widgets/overall_verification.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

class EmailScreen extends StatelessWidget {
  const EmailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppCustomLayout(
      title: 'Email PB Viewer',
      child: Consumer<EmailProvider>(
        builder: (context, provider, _) {
          // 1. Loading state
          if (provider.isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          // 2. Error state
          if (provider.hasError) {
            return Container(
              padding: const EdgeInsets.all(20),
              child: Center(
                child: Column(
                  children: [
                    const Icon(Icons.error, color: Colors.red, size: 48),
                    const SizedBox(height: 16),
                    Text(
                      provider.errorMessage,
                      style: const TextStyle(
                          color: Colors.red, fontSize: 17, height: 1.5),
                    )
                  ],
                ),
              ),
            );
          }

          // 3. No email loaded (should not normally happen)
          if (provider.email == null) {
            return const Center(
              child: Text('No email available'),
            );
          }

          final email = provider.email!;

          // 4. Success state: show email content
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Sender info
                Row(
                  children: [
                    Text(
                      "From: ",
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    Expanded(
                      child: Text(
                        '${email.senderName} <${email.senderEmailAddress}>',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Text(
                      "Subject: ",
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    Expanded(
                      child: Text(
                        email.subject,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ),
                  ],
                ),
                const Divider(height: 32),
                // Body with verification
                EmailVerificationRow(
                  label: 'Body',
                  verified: provider.bodyVerified,
                ),
                const SizedBox(height: 8),
                Text(
                  email.body,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 24),
                // Image with verification
                EmailVerificationRow(
                  label: 'Image',
                  verified: provider.imageVerified,
                ),
                const SizedBox(height: 8),
                Image.memory(
                  Uint8List.fromList(email.attachedImage),
                  gaplessPlayback: true,
                ),
                const SizedBox(height: 24),
                // Overall verification summary
                OverallVerification(provider.isVerified),
              ],
            ),
          );
        },
      ),
    );
  }
}
