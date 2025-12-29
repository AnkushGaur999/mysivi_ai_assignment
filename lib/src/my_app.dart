import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mysivi_ai/src/presentation/views/dashboard/dashboard_page.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'MySivi AI',
      theme:  ThemeData(
        primaryColor: Colors.blue.shade800,
        textTheme: GoogleFonts.latoTextTheme().copyWith(
          displayLarge: const TextStyle(fontWeight: FontWeight.bold),
          displayMedium: const TextStyle(fontWeight: FontWeight.bold),
          displaySmall: const TextStyle(fontWeight: FontWeight.bold),
          headlineLarge: const TextStyle(fontWeight: FontWeight.bold),
          headlineMedium: const TextStyle(fontWeight: FontWeight.bold),
          headlineSmall: const TextStyle(fontWeight: FontWeight.bold),
          titleLarge: const TextStyle(fontWeight: FontWeight.bold),
          titleMedium: const TextStyle(fontWeight: FontWeight.bold),
          titleSmall: const TextStyle(fontWeight: FontWeight.bold),
          bodyLarge: const TextStyle(fontWeight: FontWeight.bold),
          bodyMedium: const TextStyle(fontWeight: FontWeight.bold),
          bodySmall: const TextStyle(fontWeight: FontWeight.bold),
          labelLarge: const TextStyle(fontWeight: FontWeight.bold),
          labelMedium: const TextStyle(fontWeight: FontWeight.bold),
          labelSmall: const TextStyle(fontWeight: FontWeight.bold),
        ),
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.white,
        ),

        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: Colors.white
        )
      ),
      home: DashboardPage(),
    );
  }
}
