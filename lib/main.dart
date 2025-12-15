import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/decks_screen.dart'; // Vamos mover as telas para uma pasta 'screens'

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Definindo as cores principais inspiradas no moxes.ai
    const Color primaryColor = Color(0xFF00FFFF); // Ciano Elétrico
    const Color backgroundColor = Color(0xFF121212); // Fundo quase preto

    return MaterialApp(
      title: 'Deck Builder',
      debugShowCheckedModeBanner: false, // Remove o banner de "Debug"
      theme: ThemeData(
        // Configurações gerais do tema
        brightness: Brightness.dark,
        useMaterial3: true,

        // Cores
        scaffoldBackgroundColor: backgroundColor,
        primaryColor: primaryColor,
        colorScheme: const ColorScheme.dark(
          primary: primaryColor,
          surface: backgroundColor,
          onSurface: Colors.white,
          onPrimary: Colors.black,
        ),

        // Tipografia com Google Fonts
        textTheme: GoogleFonts.manropeTextTheme(ThemeData.dark().textTheme),

        // Tema da AppBar
        appBarTheme: AppBarTheme(
          backgroundColor: backgroundColor,
          elevation: 0, // Sem sombra
          centerTitle: true,
          titleTextStyle: GoogleFonts.manrope(
            fontWeight: FontWeight.w900, // Estilo "Black" para títulos
            fontSize: 18,
            letterSpacing: 1.2,
          ),
        ),

        // Tema do FloatingActionButton
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: primaryColor,
          foregroundColor: Colors.black,
        ),
      ),
      home: const DecksScreen(),
    );
  }
}
