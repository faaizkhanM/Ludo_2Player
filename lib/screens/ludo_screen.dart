import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lottie/lottie.dart'; // Import Lottie
import '../providers/ludo_provider.dart';
import '../models/game_models.dart';
import '../widgets/board_painter.dart';
import '../widgets/token_widget.dart';

class LudoGameScreen extends StatelessWidget {
  const LudoGameScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 255, 179, 0),
      appBar: AppBar(
        title: const Text(
          "LUDO 1V1",
          style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.5),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 240, 86, 43),
        elevation: 10,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF5D4037), Color(0xFF3E2723)],
          ),
        ),
        child: Column(
          children: [
            const SizedBox(height: 20),
            // Game Message
            Consumer<LudoProvider>(
              builder: (context, game, child) => Container(
                margin: const EdgeInsets.symmetric(horizontal: 40),
                padding: const EdgeInsets.symmetric(
                  vertical: 12,
                  horizontal: 25,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(color: Colors.white24, width: 1),
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black45,
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.circle,
                      color: game.players[game.currentPlayerIndex].color,
                      size: 16,
                    ),
                    const SizedBox(width: 10),
                    Text(
                      game.gameMessage,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),

            // THE BOARD
            Expanded(
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.5),
                            blurRadius: 20,
                            spreadRadius: 5,
                          ),
                        ],
                        border: Border.all(
                          color: const Color(0xFF2D1B18),
                          width: 8,
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: LayoutBuilder(
                          builder: (context, constraints) {
                            double boardSize = constraints.maxWidth;
                            double cellSize = boardSize / 15;

                            return Stack(
                              children: [
                                CustomPaint(
                                  size: Size(boardSize, boardSize),
                                  painter: BoardPainter(),
                                ),
                                Consumer<LudoProvider>(
                                  builder: (context, game, child) {
                                    List<Widget> tokenWidgets = [];
                                    for (var player in game.players) {
                                      for (var token in player.tokens) {
                                        tokenWidgets.add(
                                          TokenWidget(
                                            token: token,
                                            cellSize: cellSize,
                                          ),
                                        );
                                      }
                                    }
                                    return Stack(children: tokenWidgets);
                                  },
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),

            // CONTROLS
            Consumer<LudoProvider>(
              builder: (context, game, child) => Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 40),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildPlayerCard(game, 0),

                    // --- DICE WIDGET WITH LOTTIE ---
                    GestureDetector(
                      onTap: game.throwDice,
                      child: Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [Colors.white, Color(0xFFCFD8DC)],
                          ),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.3),
                              blurRadius: 10,
                              offset: const Offset(0, 5),
                            ),
                            const BoxShadow(
                              color: Colors.white38,
                              blurRadius: 0,
                              offset: Offset(0, 2),
                              blurStyle: BlurStyle.inner,
                            ),
                          ],
                        ),
                        child: Center(
                          // LOGIC: If animating, show Lottie. If not, show the number.
                          child: game.isAnimating
                              ? Lottie.asset(
                                  'assets/dice_roll.json', // Ensure you put the file in assets/dice_roll.json
                                  width: 60,
                                  height: 60,
                                  fit: BoxFit.contain,
                                )
                              : Text(
                                  "${game.diceValue == 0 ? '?' : game.diceValue}",
                                  style: TextStyle(
                                    fontSize: 36,
                                    fontWeight: FontWeight.w900,
                                    color: game.isDiceRolled
                                        ? Colors.black87
                                        : Colors.grey,
                                    fontFamily: 'Courier',
                                  ),
                                ),
                          // NOTE: If you have 6 separate files for results (dice_1.json, dice_2.json...),
                          // replace the 'child' logic above with this:
                          // child: game.isAnimating
                          //    ? Lottie.asset('assets/dice_roll.json')
                          //    : Lottie.asset('assets/dice_${game.diceValue}.json', repeat: false)
                        ),
                      ),
                    ),

                    _buildPlayerCard(game, 1),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlayerCard(LudoProvider game, int index) {
    bool isTurn = game.currentPlayerIndex == index;
    var player = game.players[index];

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isTurn ? Colors.white.withOpacity(0.1) : Colors.transparent,
        borderRadius: BorderRadius.circular(15),
        border: isTurn ? Border.all(color: Colors.white38) : null,
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF2D1B18),
              boxShadow: [
                BoxShadow(color: player.color.withOpacity(0.6), blurRadius: 10),
              ],
            ),
            child: CircleAvatar(
              backgroundColor: player.color,
              radius: 22,
              child: const Icon(Icons.person, color: Colors.white, size: 28),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            player.type == TokenType.red ? "Player 1" : "Player 2",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: isTurn ? Colors.white : Colors.white60,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
