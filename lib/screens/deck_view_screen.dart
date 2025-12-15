import 'package:flutter/material.dart';
import '../widgets/app_logo.dart'; // Importa nosso logo

class DeckViewScreen extends StatefulWidget {
  final String deckName;
  const DeckViewScreen({super.key, required this.deckName});

  @override
  State<DeckViewScreen> createState() => _DeckViewScreenState();
}

class _DeckViewScreenState extends State<DeckViewScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Remove a seta de "voltar" padrão
        automaticallyImplyLeading: false,
        // Nosso logo como botão "Home"
        leading: IconButton(
          icon: AppLogo(color: Theme.of(context).primaryColor),
          tooltip: 'Voltar para Meus Decks',
          onPressed: () {
            // Navega para a primeira rota, limpando as outras
            Navigator.of(context).popUntil((route) => route.isFirst);
          },
        ),
        title: Text(
          widget.deckName,
          style: Theme.of(
            context,
          ).appBarTheme.titleTextStyle?.copyWith(color: Colors.white),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.paste_outlined),
            tooltip: 'Importar Lista',
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.search),
            tooltip: 'Buscar Carta',
            onPressed: () {},
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: const Center(
        child: Text(
          'Deck vazio.\nUse os botões na barra superior para adicionar cartas.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 16, color: Colors.grey),
        ),
      ),
    );
  }
}
