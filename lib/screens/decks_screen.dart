import 'package:flutter/material.dart';
import '../../widgets/app_logo.dart'; // Importa nosso logo
import 'deck_view_screen.dart'; // Importa a próxima tela
import 'package:google_fonts/google_fonts.dart';
import '../widgets/mana_symbols.dart';

class DecksScreen extends StatefulWidget {
  const DecksScreen({super.key});

  @override
  State<DecksScreen> createState() => _DecksScreenState();
}

class _DecksScreenState extends State<DecksScreen> {
  // Mock data para visualização
  final List<Map<String, String>> decks = [
    {'name': 'MODERN BURN', 'format': 'Modern', 'colors': 'R'},
    {'name': 'AZORIUS CONTROL', 'format': 'Pioneer', 'colors': 'WU'},
    {'name': 'COMMANDER GO-SHINTAI', 'format': 'Commander', 'colors': 'WUBRG'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const AppLogo(),
            const SizedBox(width: 12),
            Text(
              'DECK BUILDER',
              style: Theme.of(
                context,
              ).appBarTheme.titleTextStyle?.copyWith(color: Colors.white),
            ),
          ],
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16.0),
        itemCount: decks.length,
        separatorBuilder: (context, index) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final deck = decks[index];
          return Material(
            // A cor do Material será a cor de superfície (nosso cinza escuro)
            color: Colors.white.withAlpha(13),
            borderRadius: BorderRadius.circular(8),
            child: InkWell(
              // InkWell é um GestureDetector com um efeito de "tinta" customizável
              borderRadius: BorderRadius.circular(8),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DeckViewScreen(deckName: deck['name']!),
                ),
              ),
              // Define a cor do "splash" como transparente, removendo o efeito visual
              splashColor: Colors.transparent,
              highlightColor: Colors.white.withAlpha(13),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 20,
                ),
                // A decoração agora é mais simples, pois a cor já está no Material
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(8),
                    bottomLeft: Radius.circular(8),
                  ),
                  border: Border(
                    left: BorderSide(
                      color: Theme.of(context).primaryColor,
                      width: 4,
                    ),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      deck['name']!,
                      style: GoogleFonts.manrope(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Text(
                          '${deck['format']} • ',
                          style: GoogleFonts.manrope(
                            color: Colors.grey[400],
                            fontSize: 14,
                          ),
                        ),
                        if (deck['colors'] != null &&
                            deck['colors']!.isNotEmpty)
                          ManaSymbols(colors: deck['colors']!, size: 16),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const DeckViewScreen(deckName: 'Novo Deck'),
          ),
        ),
        child: const Icon(Icons.add, size: 28),
      ),
    );
  }
}
