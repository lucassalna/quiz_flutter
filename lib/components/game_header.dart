import 'package:flutter/material.dart';

class GameHeader extends StatelessWidget {
  final bool gameOver;
  final String winner;
  final bool isXTurn;

  const GameHeader({
    super.key,
    required this.gameOver,
    required this.winner,
    required this.isXTurn,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Text(
        gameOver
            ? (winner == 'Empate' ? '¡Empate!' : '¡Ganador: $winner!')
            : 'Turno: ${isXTurn ? "X" : "O"}',
        style: const TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
