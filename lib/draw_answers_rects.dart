import 'package:flutter/material.dart';
import 'package:flutter_application_7/draw_liquid_box.dart';

void drawAnswersRect(
  double diameter,
  Path path,
  Canvas canvas,
  Paint paint,
  Size size,
  double answersValue,
  bool? isCorrect,
  int? selectedIndex,
) {
  double margin = diameter * 0.05;
  double boxWidth = (diameter - (margin * 3)) / 2;
  double boxHeight = diameter * 0.21;
  double startY = diameter * 1.23;
  double radiusVal = diameter * 0.07;
  double gapY = diameter * 0.04;

  RSuperellipse rSuperellipse = RSuperellipse.fromLTRBAndCorners(
    margin,
    startY,
    margin + boxWidth,
    startY + boxHeight,
    bottomRight: Radius.circular(radiusVal),
    topLeft: Radius.circular(radiusVal),
  );

  path.close();

  paint
    ..style = PaintingStyle.fill
    ..shader =
        LinearGradient(
          colors: [const Color(0xff363795), const Color(0xff005c97)],
          tileMode: TileMode.clamp,
        ).createShader(
          Rect.fromLTRB(margin, startY, margin + boxWidth, startY + boxHeight),
        );

  canvas.drawPath(path, paint);

  paint.shader = null;
  paint.color = const Color.fromARGB(50, 4, 15, 8);
  canvas.drawRSuperellipse(rSuperellipse, paint);
  drawLiquidBox(
    canvas,
    size,
    rSuperellipse,
    0.88,
    answersValue * 1.5,
    isCorrect,
    selectedIndex,
    0,
  );

  RSuperellipse rSuperellipse2 = RSuperellipse.fromLTRBAndCorners(
    rSuperellipse.right + margin,
    startY,
    rSuperellipse.right + margin + boxWidth,
    startY + boxHeight,
    topRight: Radius.circular(radiusVal),
    bottomLeft: Radius.circular(radiusVal),
  );

  RSuperellipse rSuperellipse3 = RSuperellipse.fromLTRBAndCorners(
    margin,
    rSuperellipse.bottom + gapY,
    margin + boxWidth,
    rSuperellipse.bottom + gapY + boxHeight,
    topRight: Radius.circular(radiusVal),
    bottomLeft: Radius.circular(radiusVal),
  );

  RSuperellipse rSuperellipse4 = RSuperellipse.fromLTRBAndCorners(
    rSuperellipse.right + margin,
    rSuperellipse.bottom + gapY,
    rSuperellipse.right + margin + boxWidth,
    rSuperellipse.bottom + gapY + boxHeight,
    topLeft: Radius.circular(radiusVal),
    bottomRight: Radius.circular(radiusVal),
  );

  canvas.drawRSuperellipse(rSuperellipse2, paint);
  drawLiquidBox(
    canvas,
    size,
    rSuperellipse2,
    0.88,
    answersValue * 1.5,
    isCorrect,
    selectedIndex,
    1,
  );

  canvas.drawRSuperellipse(rSuperellipse3, paint);
  drawLiquidBox(
    canvas,
    size,
    rSuperellipse3,
    0.88,
    answersValue * 1.5,
    isCorrect,
    selectedIndex,
    2,
  );

  canvas.drawRSuperellipse(rSuperellipse4, paint);
  drawLiquidBox(
    canvas,
    size,
    rSuperellipse4,
    0.88,
    answersValue * 1.5,
    isCorrect,
    selectedIndex,
    3,
  );
}
