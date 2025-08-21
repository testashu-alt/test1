import 'package:flutter/material.dart';

void main() {
  runApp(const FoodSaveApp());
}

class FoodSaveApp extends StatelessWidget {
  const FoodSaveApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FoodSave',
      theme: ThemeData(
        primaryColor: const Color(0xFF2E86C1),
        colorScheme: const ColorScheme(
          primary: Color(0xFF2E86C1),
          secondary: Color(0xFF27AE60),
          surface: Color(0xFFF8F9FA),
          background: Color(0xFFF9F9F9),
          error: Color(0xFFE74C3C),
          onPrimary: Colors.white,
          onSecondary: Colors.white,
          onSurface: Color(0xFF333333),
          onBackground: Color(0xFF333333),
          onError: Colors.white,
          brightness: Brightness.light,
        ),
        textTheme: GoogleFonts.poppinsTextTheme(
          Theme.of(context).textTheme,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF8F9FA),
          foregroundColor: Color(0xFF2C3E50),
          elevation: 0,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFF39C12),
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: const Color(0xFF2E86C1),
            side: const BorderSide(color: Color(0xFF2E86C1)),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
          ),
        ),
        cardTheme: widget(
          child: CardTheme(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ),
      ),
      
      debugShowCheckedModeBanner: false,
    );
  }
  
  widget({required CardTheme child}) {}
}

class HomeScreen {
  const HomeScreen();
}

class GoogleFonts {
  static poppinsTextTheme(TextTheme textTheme) {}
}