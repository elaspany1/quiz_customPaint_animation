import 'dart:math';

import 'package:flutter/material.dart';

void drawLiquidBox(
  Canvas canvas,
  Size size,
  RSuperellipse rRect,
  double fillProgress,
  double animValue,
  bool? isCorrect,
  int? selectedIndex,
  int boxIndex,
) {
  canvas.save();
  canvas.clipRSuperellipse(rRect);

  double boxHeight = rRect.bottom - rRect.top;
  double liquidLevel = rRect.bottom - (boxHeight * fillProgress);

  final liquidPaint = Paint()
    ..shader = LinearGradient(
      colors: [Color(0xff00c6ff), Color(0xff0072ff)],
      tileMode: TileMode.clamp,
    ).createShader(rRect.middleRect)
    ..style = PaintingStyle.fill;

  final path = Path(); 
  path.moveTo(rRect.left, rRect.bottom);

  double waveAmplitude = 6.0;
  if (isCorrect != null && selectedIndex == boxIndex) {
    liquidPaint
      ..shader = null
      ..color = isCorrect ? Color(0xff4CAF50) : Color(0xffE53935);
  }
  for (double x = rRect.left; x <= rRect.right; x += 2) {
    double y =
        liquidLevel + waveAmplitude * sin((x * 0.05) + (animValue * 2 * pi));
    path.lineTo(x, y);
  }

  path.lineTo(rRect.right, rRect.bottom);
  path.close();

  canvas.drawPath(path, liquidPaint);
  canvas.restore();
}
