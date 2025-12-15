import 'package:flutter/material.dart';

class ManaSymbols extends StatelessWidget {
  final String colors;
  final double size;

  const ManaSymbols({super.key, required this.colors, this.size = 16.0});

  // Mapeia a letra da cor para uma cor real do Flutter
  static final Map<String, Color> _colorMap = {
    'W': const Color(0xFFF8F6D8),
    'U': const Color(0xFF0E68AB),
    'B': const Color(0xFF150B00),
    'R': const Color(0xFFD3202A),
    'G': const Color(0xFF00733E),
  };

  @override
  Widget build(BuildContext context) {
    const colorOrder = 'WUBRG';
    final sortedColors = colors.split('')
      ..sort((a, b) => colorOrder.indexOf(a).compareTo(colorOrder.indexOf(b)));

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: sortedColors.map((char) {
        return Padding(
          padding: const EdgeInsets.only(right: 5.0),
          // Desenha um simples círculo com a cor de mana
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: _colorMap[char] ?? Colors.grey, // Usa a cor do mapa
              shape: BoxShape.circle,
              // Adiciona uma borda preta sutil para definição
              border: Border.all(
                color: Colors.black.withOpacity(0.8),
                width: 1.5,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
