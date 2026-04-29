import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() => runApp(const IQFlixApp());

class IQFlixApp extends StatelessWidget {
  const IQFlixApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'IQFLIX',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0B0B0F),
        primaryColor: const Color(0xFFE50914),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFE50914),
          surface: Color(0xFF1A1A1F),
        ),
        fontFamily: 'Roboto',
      ),
      home: const SplashScreen(),
    );
  }
}
