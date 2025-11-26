import 'dart:math';
import 'package:flutter/material.dart';

// --- CONSTANTS ---

/// Defines the steps/coordinates for the board logic (15x15 grid).
class LudoPath {
  static const List<int> safeSpots = [8, 21, 34, 47];

  // Player 1 (Red) Path
  static const List<Point<int>> player1Path = [
    Point(6, 1), Point(6, 2), Point(6, 3), Point(6, 4), Point(6, 5),
    Point(5, 6),
    Point(4, 6),
    Point(3, 6),
    Point(2, 6),
    Point(1, 6),
    Point(0, 6),
    Point(0, 7), Point(0, 8),
    Point(1, 8), Point(2, 8), Point(3, 8), Point(4, 8), Point(5, 8),
    Point(6, 9),
    Point(6, 10),
    Point(6, 11),
    Point(6, 12),
    Point(6, 13),
    Point(6, 14),
    Point(7, 14), Point(8, 14),
    Point(8, 13), Point(8, 12), Point(8, 11), Point(8, 10), Point(8, 9),
    Point(9, 8),
    Point(10, 8),
    Point(11, 8),
    Point(12, 8),
    Point(13, 8),
    Point(14, 8),
    Point(14, 7), Point(14, 6),
    Point(13, 6), Point(12, 6), Point(11, 6), Point(10, 6), Point(9, 6),
    Point(8, 5),
    Point(8, 4),
    Point(8, 3),
    Point(8, 2),
    Point(8, 1),
    Point(8, 0),
    Point(7, 0),
    // Victory Path
    Point(7, 1),
    Point(7, 2),
    Point(7, 3),
    Point(7, 4),
    Point(7, 5),
    Point(7, 6),
  ];

  // Player 2 (Yellow) Path
  static const List<Point<int>> player2Path = [
    Point(13, 8), Point(12, 8), Point(11, 8), Point(10, 8), Point(9, 8),
    Point(8, 9),
    Point(8, 10),
    Point(8, 11),
    Point(8, 12),
    Point(8, 13),
    Point(8, 14),
    Point(7, 14), Point(6, 14),
    Point(6, 13), Point(6, 12), Point(6, 11), Point(6, 10), Point(6, 9),
    Point(5, 8),
    Point(4, 8),
    Point(3, 8),
    Point(2, 8),
    Point(1, 8),
    Point(0, 8),
    Point(0, 7), Point(0, 6),
    Point(1, 6), Point(2, 6), Point(3, 6), Point(4, 6), Point(5, 6),
    Point(6, 5),
    Point(6, 4),
    Point(6, 3),
    Point(6, 2),
    Point(6, 1),
    Point(6, 0),
    Point(7, 0), Point(8, 0),
    Point(8, 1), Point(8, 2), Point(8, 3), Point(8, 4), Point(8, 5),
    Point(9, 6),
    Point(10, 6),
    Point(11, 6),
    Point(12, 6),
    Point(13, 6),
    Point(14, 6),
    Point(14, 7),
    // Victory Path
    Point(13, 7),
    Point(12, 7),
    Point(11, 7),
    Point(10, 7),
    Point(9, 7),
    Point(8, 7),
  ];
}

// --- DATA MODELS ---

enum TokenType { red, yellow }

class Token {
  final int id;
  final TokenType type;
  int positionIndex; // -1 means home, >= 0 means on path
  bool isHome;
  bool isFinished;

  // For animation logic
  Point<int> currentGridPosition;

  Token({
    required this.id,
    required this.type,
    this.positionIndex = -1,
    this.isHome = true,
    this.isFinished = false,
    required this.currentGridPosition,
  });
}

class Player {
  final TokenType type;
  final Color color;
  final List<Token> tokens;
  final List<Point<int>> path;

  Player({
    required this.type,
    required this.color,
    required this.tokens,
    required this.path,
  });

  bool get hasWon => tokens.every((t) => t.isFinished);
}
