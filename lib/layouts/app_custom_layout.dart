import 'package:email_pb_viewer/provider/theme_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AppCustomLayout extends StatelessWidget {
  final String title;
  final Widget child;
  final Color? bodyBgColor;
  const AppCustomLayout(
      {super.key, required this.title, required this.child, this.bodyBgColor});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          title,
          style: TextStyle(
            color: Theme.of(context).appBarTheme.titleTextStyle?.color,
            fontSize: 17,
            fontWeight: FontWeight.w700,
          ),
        ),
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        actions: [
          IconButton(
            icon: Icon(
              context.watch<ThemeProvider>().themeMode == ThemeMode.dark
                  ? Icons.wb_sunny
                  : Icons.mode_night,
            ),
            style: IconButton.styleFrom(
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              context.read<ThemeProvider>().toggleTheme();
            },
          ),
        ],
      ),
      body: Container(
        color: bodyBgColor ?? Theme.of(context).colorScheme.surface,
        height: double.infinity,
        padding: const EdgeInsets.all(20),
        child: child,
      ),
    );
  }
}
