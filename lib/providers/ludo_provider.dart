import 'dart:math';
import 'package:flutter/material.dart';
import '../models/game_models.dart';

class LudoProvider extends ChangeNotifier {
  List<Player> players = [];
  int currentPlayerIndex = 0;
  int diceValue = 0;
  bool isDiceRolled = false;
  bool isAnimating = false;
  String gameMessage = "Player 1's Turn";

  LudoProvider() {
    _initializeGame();
  }

  void _initializeGame() {
    // Initialize Player 1 (Red)
    List<Token> p1Tokens = List.generate(
      4,
      (i) => Token(
        id: i,
        type: TokenType.red,
        currentGridPosition: _getHomePosition(TokenType.red, i),
      ),
    );

    // Initialize Player 2 (Yellow)
    List<Token> p2Tokens = List.generate(
      4,
      (i) => Token(
        id: i + 4,
        type: TokenType.yellow,
        currentGridPosition: _getHomePosition(TokenType.yellow, i),
      ),
    );

    players = [
      Player(
        type: TokenType.red,
        color: Colors.red,
        tokens: p1Tokens,
        path: LudoPath.player1Path,
      ),
      Player(
        type: TokenType.yellow,
        color: Colors.amber,
        tokens: p2Tokens,
        path: LudoPath.player2Path,
      ),
    ];

    currentPlayerIndex = 0;
    diceValue = 0;
    isDiceRolled = false;
    gameMessage = "Player 1 (Red) - Roll Dice!";
    notifyListeners();
  }

  Point<int> _getHomePosition(TokenType type, int index) {
    if (type == TokenType.red) {
      List<Point<int>> homes = [
        Point(2, 2),
        Point(2, 3),
        Point(3, 2),
        Point(3, 3),
      ];
      return homes[index];
    } else {
      List<Point<int>> homes = [
        Point(11, 11),
        Point(11, 12),
        Point(12, 11),
        Point(12, 12),
      ];
      return homes[index];
    }
  }

  // --- ACTIONS ---

  void throwDice() async {
    if (isDiceRolled || isAnimating) return;

    isAnimating = true;
    for (int i = 0; i < 5; i++) {
      diceValue = Random().nextInt(6) + 1;
      notifyListeners();
      await Future.delayed(const Duration(milliseconds: 100));
    }

    isDiceRolled = true;
    isAnimating = false;

    if (!_canAnyTokenMove(players[currentPlayerIndex])) {
      gameMessage = "No moves! Switching turn...";
      notifyListeners();
      await Future.delayed(const Duration(seconds: 1));
      _switchTurn();
    } else {
      gameMessage = "Select a token to move";
    }
    notifyListeners();
  }

  bool _canAnyTokenMove(Player player) {
    for (var token in player.tokens) {
      if (token.isFinished) continue;
      if (token.isHome && diceValue == 6) return true;
      if (!token.isHome &&
          (token.positionIndex + diceValue < player.path.length))
        return true;
    }
    return false;
  }

  void moveToken(Token token) async {
    if (!isDiceRolled || isAnimating) return;
    if (token.type != players[currentPlayerIndex].type) return;

    Player player = players[currentPlayerIndex];

    // Move from Home
    if (token.isHome) {
      if (diceValue == 6) {
        token.isHome = false;
        token.positionIndex = 0;
        token.currentGridPosition = player.path[0];
        _postMoveLogic(diceValue == 6);
      }
      return;
    }

    // Move on Path
    int newIndex = token.positionIndex + diceValue;
    if (newIndex >= player.path.length) return;

    isAnimating = true;
    token.positionIndex = newIndex;
    token.currentGridPosition = player.path[token.positionIndex];

    if (newIndex == player.path.length - 1) {
      token.isFinished = true;
      gameMessage = "Token Finished!";
    }

    notifyListeners();
    bool killed = _checkCollision(token, player);
    await Future.delayed(const Duration(milliseconds: 500));
    isAnimating = false;

    if (player.hasWon) {
      gameMessage = "${player.type == TokenType.red ? 'Red' : 'Yellow'} WINS!";
      isDiceRolled = false;
      notifyListeners();
      return;
    }

    _postMoveLogic(diceValue == 6 || killed);
  }

  bool _checkCollision(Token currentToken, Player currentPlayer) {
    if (currentToken.isFinished) return false;
    Player opponent = players[(currentPlayerIndex + 1) % 2];

    for (var opToken in opponent.tokens) {
      if (!opToken.isHome && !opToken.isFinished) {
        if (opToken.currentGridPosition == currentToken.currentGridPosition) {
          opToken.isHome = true;
          opToken.positionIndex = -1;
          opToken.currentGridPosition = _getHomePosition(
            opToken.type,
            opToken.id % 4,
          );
          gameMessage = "OPPONENT CAPTURED!";
          notifyListeners();
          return true;
        }
      }
    }
    return false;
  }

  void _postMoveLogic(bool bonusTurn) {
    if (bonusTurn) {
      isDiceRolled = false;
      gameMessage = "Roll Again!";
    } else {
      _switchTurn();
    }
    notifyListeners();
  }

  void _switchTurn() {
    isDiceRolled = false;
    currentPlayerIndex = (currentPlayerIndex + 1) % 2;
    gameMessage =
        "${players[currentPlayerIndex].type == TokenType.red ? 'Red' : 'Yellow'}'s Turn";
    notifyListeners();
  }
}
