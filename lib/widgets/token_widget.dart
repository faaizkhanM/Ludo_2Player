import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/game_models.dart';
import '../providers/ludo_provider.dart';

class TokenWidget extends StatelessWidget {
  final Token token;
  final double cellSize; // Received from parent

  const TokenWidget({super.key, required this.token, required this.cellSize});

  @override
  Widget build(BuildContext context) {
    final game = Provider.of<LudoProvider>(context, listen: false);
    double tokenSize = cellSize * 0.75;

    Color baseColor = token.type == TokenType.red
        ? const Color(0xFFE53935)
        : const Color(0xFFFFB300);
    Color darkColor = token.type == TokenType.red
        ? const Color(0xFFB71C1C)
        : const Color(0xFFFF6F00);

    // AnimatedPositioned must be a direct child of Stack.
    // Now that LayoutBuilder is gone, this works correctly.
    return AnimatedPositioned(
      duration: const Duration(milliseconds: 300),
      curve: Curves.elasticOut,
      left: token.currentGridPosition.y * cellSize + (cellSize - tokenSize) / 2,
      top: token.currentGridPosition.x * cellSize + (cellSize - tokenSize) / 2,
      width: tokenSize,
      height: tokenSize,
      child: GestureDetector(
        onTap: () => game.moveToken(token),
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.4),
                blurRadius: 4,
                offset: const Offset(2, 4),
              ),
            ],
            gradient: RadialGradient(
              colors: [baseColor.withOpacity(0.9), baseColor, darkColor],
              center: const Alignment(-0.4, -0.4),
              radius: 1.0,
            ),
            border: Border.all(
              color: Colors.white.withOpacity(0.9),
              width: 1.5,
            ),
          ),
          child: Stack(
            children: [
              Center(
                child: Container(
                  width: tokenSize * 0.6,
                  height: tokenSize * 0.6,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        darkColor.withOpacity(0.5),
                        baseColor.withOpacity(0.2),
                      ],
                    ),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.4),
                      width: 1,
                    ),
                  ),
                ),
              ),
              Center(
                child: token.isFinished
                    ? const Icon(Icons.star, color: Colors.white, size: 14)
                    : Icon(
                        Icons.emoji_events,
                        color: Colors.white.withOpacity(0.6),
                        size: 12,
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
