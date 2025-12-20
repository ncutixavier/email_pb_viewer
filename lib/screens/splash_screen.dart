import 'package:email_pb_viewer/screens/email_screen.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // Simulate a short splash delay
    Future.delayed(const Duration(seconds: 2), () {
      // Navigate to EmailScreen
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => const EmailScreen(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.email_outlined,
              size: 64,
            ),
            const SizedBox(height: 16),
            Text(
              'Email PB Viewer',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 24),
            const CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
