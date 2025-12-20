

import 'package:email_pb_viewer/provider/email_provider.dart';
import 'package:email_pb_viewer/provider/theme_provider.dart';
import 'package:email_pb_viewer/repositories/email_repository.dart';
import 'package:email_pb_viewer/screens/splash_screen.dart';
import 'package:email_pb_viewer/services/email_message_loader.dart';
import 'package:email_pb_viewer/services/email_message_verifier.dart';
import 'package:email_pb_viewer/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(
          create: (_) => EmailProvider(
            EmailRepository(EmailMessageLoader()),
            EmailMessageVerifier(),
          )..loadAndVerifyEmail(),
        ),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
  builder: (context, themeProvider, _) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Email PB Viewer',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.themeMode,
      home: const SplashScreen(),
    );
  },
);
  }
}
