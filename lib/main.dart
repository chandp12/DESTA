import 'package:flutter/material.dart';
import 'package:petshop_app/pages/splash_page.dart';
import 'package:petshop_app/theme/app_theme.dart';

void main() {
  runApp(const PetshopApp());
}

class PetshopApp extends StatelessWidget {
  const PetshopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Coffee Shop',
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      home: const SplashPage(),
    );
  }
}
