import 'package:flutter/material.dart';
import '../config/theme.dart';
import 'routes.dart';

class SassApp extends StatelessWidget {
  const SassApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'sass',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: AppRoutes.splash,
      onGenerateRoute: AppRoutes.generateRoute,
    );
  }
}
