import 'package:flutter/material.dart';
import 'screens/categories_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MealDB Recipes',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Color(0xFFE7B9A7), 
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xFFC97C5D), 
          foregroundColor: Colors.white,
          elevation: 2,
        ),
      ),
      home: const CategoriesScreen(),
    );
  }
}
