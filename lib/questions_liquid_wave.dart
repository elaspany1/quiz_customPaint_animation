import 'dart:math';

import 'package:flutter/material.dart';

double questionsLiquidWave(Size size, Path path, double animationValue) {
  double diameter = min(size.width, size.height);
  double dy =
      (diameter * 1.16) - (diameter * 0.82) * animationValue / (pi / 3.1);
  double margin = diameter * 0.04;

  path.moveTo(margin, diameter * 1.1);
  for (double i = margin; i < diameter - margin; i++) {
    path.lineTo(
      i,
      dy -
          (diameter * 0.025) *
              sin(i * 4 * pi / diameter + (animationValue * pi)),
    );
  }
  path.lineTo(diameter - margin, diameter * 1.22);
  path.cubicTo(
    diameter * 0.7,
    diameter * 1.07,
    diameter * 0.6,
    diameter * 1.32,
    margin,
    diameter * 1.14,
  );
  return diameter;
}
