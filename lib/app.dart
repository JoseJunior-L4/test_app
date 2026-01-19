import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'router.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'test_app',
      routerConfig: router,
      theme: AppTheme.theme,
    );
  }
}

