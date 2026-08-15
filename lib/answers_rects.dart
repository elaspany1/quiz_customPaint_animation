import 'dart:math';

import 'package:flutter/material.dart';

List<Rect> answersRects(BoxConstraints constraints) {
  Size size = constraints.biggest;
  double diameter = min(size.width, size.height);

  double margin = diameter * 0.05;
  double boxWidth = (diameter - (margin * 3)) / 2;
  double boxHeight = diameter * 0.21;
  double startY = diameter * 1.23;
  double gapY = diameter * 0.04;

  List<Rect> answerRects = [
    Rect.fromLTWH(margin, startY, boxWidth, boxHeight),
    Rect.fromLTWH(margin + boxWidth + margin, startY, boxWidth, boxHeight),
    Rect.fromLTWH(margin, startY + boxHeight + gapY, boxWidth, boxHeight),
    Rect.fromLTWH(
      margin + boxWidth + margin,
      startY + boxHeight + gapY,
      boxWidth,
      boxHeight,
    ),
  ];
  return answerRects;
}
