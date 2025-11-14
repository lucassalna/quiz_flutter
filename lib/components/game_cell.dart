import 'package:flutter/material.dart';

class GameCell extends StatelessWidget {
  final String value;
  final VoidCallback onTap;

  const GameCell({
    super.key,
    required this.value,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.blue.shade100,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Colors.blue.shade300,
            width: 2,
          ),
        ),
        child: Center(
          child: Text(
            value,
            style: TextStyle(
              fontSize: 60,
              fontWeight: FontWeight.bold,
              color: value == 'X' ? Colors.red : Colors.green,
            ),
          ),
        ),
      ),
    );
  }
}
