import 'package:flutter/material.dart';
import 'config/theme/app_theme.dart';
import 'presentation/screens/register_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App Registro',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.getTheme(),
      home: const RegisterScreen(),
    );
  }
}