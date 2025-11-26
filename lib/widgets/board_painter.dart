import 'package:flutter/material.dart';

class BoardPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    double cellW = size.width / 15;
    double cellH = size.height / 15;

    // Palette
    final Color cRed = const Color(0xFFE53935);
    final Color cGreen = const Color(0xFF43A047);
    final Color cYellow = const Color(0xFFFFB300);
    final Color cBlue = const Color(0xFF1E88E5);
    final Color cWhite = Colors.white;
    final Color cBorder = const Color(0xFF4E342E); // Dark Wood color

    final Paint fillPaint = Paint()..style = PaintingStyle.fill;
    final Paint strokePaint = Paint()
      ..style = PaintingStyle.stroke
      ..color = Colors.black12
      ..strokeWidth = 1.0;

    final Paint borderPaint = Paint()
      ..style = PaintingStyle.stroke
      ..color = cBorder
      ..strokeWidth = 1.5;

    // 1. Draw Base Board (White)
    fillPaint.color = cWhite;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, size.height),
        const Radius.circular(12),
      ),
      fillPaint,
    );

    // 2. Draw 4 Home Squares
    _drawHomeBase(
      canvas,
      0,
      0,
      cellW * 6,
      cellH * 6,
      cRed,
      borderPaint,
    ); // Top Left (Red)
    _drawHomeBase(
      canvas,
      cellW * 9,
      0,
      cellW * 6,
      cellH * 6,
      cGreen,
      borderPaint,
    ); // Top Right (Green)
    _drawHomeBase(
      canvas,
      0,
      cellH * 9,
      cellW * 6,
      cellH * 6,
      cBlue,
      borderPaint,
    ); // Bottom Left (Blue)
    _drawHomeBase(
      canvas,
      cellW * 9,
      cellH * 9,
      cellW * 6,
      cellH * 6,
      cYellow,
      borderPaint,
    ); // Bottom Right (Yellow)

    // 3. Grid Lines
    // Vertical Lines
    for (int i = 6; i <= 9; i++) {
      canvas.drawLine(
        Offset(i * cellW, 0),
        Offset(i * cellW, size.height),
        strokePaint,
      );
    }
    // Horizontal Lines
    for (int i = 6; i <= 9; i++) {
      canvas.drawLine(
        Offset(0, i * cellH),
        Offset(size.width, i * cellH),
        strokePaint,
      );
    }
    // Cross lines (The small cells in the arms)
    for (int i = 0; i < 15; i++) {
      // Vertical lines in middle horizontal strip
      if (i >= 6 && i <= 9) {
        canvas.drawLine(
          Offset(i * cellW, 0),
          Offset(i * cellW, size.height),
          strokePaint,
        );
      }
      // Horizontal lines in middle vertical strip
      if (i >= 6 && i <= 9) {
        canvas.drawLine(
          Offset(0, i * cellH),
          Offset(size.width, i * cellH),
          strokePaint,
        );
      }
      // Draw the individual cell divisions for the arms
      // Left Arm
      canvas.drawLine(
        Offset(cellW * i, cellH * 6),
        Offset(cellW * i, cellH * 9),
        strokePaint,
      );
      // Right Arm
      canvas.drawLine(
        Offset(cellW * i, cellH * 6),
        Offset(cellW * i, cellH * 9),
        strokePaint,
      );
      // Top Arm
      canvas.drawLine(
        Offset(cellW * 6, cellH * i),
        Offset(cellW * 9, cellH * i),
        strokePaint,
      );
      // Bottom Arm
      canvas.drawLine(
        Offset(cellW * 6, cellH * i),
        Offset(cellW * 9, cellH * i),
        strokePaint,
      );
    }

    // 4. Colored Paths (Home Runs) - NOW CENTERED

    // Red Strip (Left) - Row 7
    fillPaint.color = cRed;
    for (int i = 1; i < 6; i++)
      canvas.drawRect(
        Rect.fromLTWH(cellW * i, cellH * 7, cellW, cellH),
        fillPaint,
      );
    // Red Start Square
    canvas.drawRect(
      Rect.fromLTWH(cellW * 1, cellH * 6, cellW, cellH),
      fillPaint,
    );

    // Green Strip (Top) - Col 7
    fillPaint.color = cGreen;
    for (int i = 1; i < 6; i++)
      canvas.drawRect(
        Rect.fromLTWH(cellW * 7, cellH * i, cellW, cellH),
        fillPaint,
      );
    // Green Start Square
    canvas.drawRect(
      Rect.fromLTWH(cellW * 8, cellH * 1, cellW, cellH),
      fillPaint,
    );

    // Yellow Strip (Right) - Row 7
    fillPaint.color = cYellow;
    for (int i = 9; i < 14; i++)
      canvas.drawRect(
        Rect.fromLTWH(cellW * i, cellH * 7, cellW, cellH),
        fillPaint,
      );
    // Yellow Start Square
    canvas.drawRect(
      Rect.fromLTWH(cellW * 13, cellH * 8, cellW, cellH),
      fillPaint,
    );

    // Blue Strip (Bottom) - Col 7
    fillPaint.color = cBlue;
    for (int i = 9; i < 14; i++)
      canvas.drawRect(
        Rect.fromLTWH(cellW * 7, cellH * i, cellW, cellH),
        fillPaint,
      );
    // Blue Start Square
    canvas.drawRect(
      Rect.fromLTWH(cellW * 6, cellH * 13, cellW, cellH),
      fillPaint,
    );

    // 5. Safe Spots (Stars) - Add visual marker
    _drawSafeSpot(canvas, cellW * 1, cellH * 6); // Red Start
    _drawSafeSpot(canvas, cellW * 8, cellH * 1); // Green Start
    _drawSafeSpot(canvas, cellW * 13, cellH * 8); // Yellow Start
    _drawSafeSpot(canvas, cellW * 6, cellH * 13); // Blue Start

    // Draw other common safe spots
    _drawSafeSpot(canvas, cellW * 6, cellH * 2);
    _drawSafeSpot(canvas, cellW * 12, cellH * 6);
    _drawSafeSpot(canvas, cellW * 8, cellH * 12);
    _drawSafeSpot(canvas, cellW * 2, cellH * 8);

    // 6. Center Triangle
    Path centerPath = Path();

    // Red Tri (Left)
    fillPaint.color = cRed;
    centerPath.moveTo(cellW * 6, cellH * 6);
    centerPath.lineTo(cellW * 6, cellH * 9);
    centerPath.lineTo(size.width / 2, size.height / 2);
    centerPath.close();
    canvas.drawPath(centerPath, fillPaint);

    // Green Tri (Top)
    centerPath.reset();
    fillPaint.color = cGreen;
    centerPath.moveTo(cellW * 6, cellH * 6);
    centerPath.lineTo(cellW * 9, cellH * 6);
    centerPath.lineTo(size.width / 2, size.height / 2);
    centerPath.close();
    canvas.drawPath(centerPath, fillPaint);

    // Yellow Tri (Right)
    centerPath.reset();
    fillPaint.color = cYellow;
    centerPath.moveTo(cellW * 9, cellH * 6);
    centerPath.lineTo(cellW * 9, cellH * 9);
    centerPath.lineTo(size.width / 2, size.height / 2);
    centerPath.close();
    canvas.drawPath(centerPath, fillPaint);

    // Blue Tri (Bottom)
    centerPath.reset();
    fillPaint.color = cBlue;
    centerPath.moveTo(cellW * 6, cellH * 9);
    centerPath.lineTo(cellW * 9, cellH * 9);
    centerPath.lineTo(size.width / 2, size.height / 2);
    centerPath.close();
    canvas.drawPath(centerPath, fillPaint);

    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), borderPaint);
  }

  void _drawHomeBase(
    Canvas canvas,
    double x,
    double y,
    double w,
    double h,
    Color color,
    Paint borderPaint,
  ) {
    final Paint fill = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    final Paint whiteFill = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    canvas.drawRect(Rect.fromLTWH(x, y, w, h), fill);
    canvas.drawRect(Rect.fromLTWH(x, y, w, h), borderPaint);

    double padding = w * 0.15;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          x + padding,
          y + padding,
          w - padding * 2,
          h - padding * 2,
        ),
        const Radius.circular(10),
      ),
      whiteFill,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          x + padding,
          y + padding,
          w - padding * 2,
          h - padding * 2,
        ),
        const Radius.circular(10),
      ),
      borderPaint,
    );
  }

  void _drawSafeSpot(Canvas canvas, double x, double y) {
    // Just draw the star icon on top
    TextPainter tp = TextPainter(
      text: TextSpan(
        text: String.fromCharCode(Icons.star.codePoint),
        style: TextStyle(
          fontSize: 16,
          fontFamily: Icons.star.fontFamily,
          color: Colors.black26,
        ),
      ),
      textDirection: TextDirection.ltr,
    );
    tp.layout();
    tp.paint(canvas, Offset(x + 2, y + 2));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
