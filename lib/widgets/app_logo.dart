import 'package:flutter/material.dart';

class AppLogo extends StatelessWidget {
  final double size;
  final Color color;

  const AppLogo({
    super.key,
    this.size = 28.0, // Tamanho padrão
    this.color = Colors.white, // Cor padrão
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Silhueta da carta
          Transform.rotate(
            angle: -0.1, // Leve rotação para dar estilo
            child: Container(
              width: size * 0.7,
              height: size,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(size * 0.15),
                border: Border.all(color: color, width: size * 0.07),
              ),
            ),
          ),
          // Ícone de lápis (construção)
          Icon(
            Icons.edit_outlined,
            size: size * 0.6,
            color: color,
          ),
        ],
      ),
    );
  }
}
