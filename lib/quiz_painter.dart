import 'dart:math';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_application_7/draw_answers_rects.dart';
import 'package:flutter_application_7/questions_liquid_wave.dart';

class QuizPainter extends CustomPainter {
  final double animationValue;
  final double answersValue;
  final bool? isCorrect;
  final int? selectedIndex;
  final int questionsLength;
  final List<Color> circleColors;
  QuizPainter({
    required this.animationValue,
    required this.answersValue,
    required this.isCorrect,
    required this.selectedIndex,
    required this.questionsLength,
    required this.circleColors,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final bgPaint = Paint()
      ..style = PaintingStyle.fill
      ..color = Color.lerp(
        const Color(0xff2c3e50),
        const Color(0xff4ca1af),
        answersValue,
      )!;

    Paint linePaint = Paint();
    double minSize = min(size.width, size.height);

    //double y = minSize - (minSize - 5) * animationValue;
    double radius = minSize * 0.02;
    double spacing = minSize * 0.06;
    double left = minSize * 0.04;
    double bottom = minSize * 0.23;
    canvas.drawPaint(bgPaint);

    final path = Path();
    double diameter = questionsLiquidWave(size, path, animationValue);

    final generalPaint = Paint();

    drawAnswersRect(
      diameter,
      path,
      canvas,
      generalPaint,
      size,
      answersValue,
      isCorrect,
      selectedIndex,
    );

    final timerCenter = Offset(size.width * 0.5, diameter * 1.46);
    final timerRadius = diameter * 0.04;

    final timerBgPaint = Paint()
      ..style = PaintingStyle.fill
      ..blendMode = BlendMode.hue;

    canvas.drawCircle(timerCenter, timerRadius, timerBgPaint);
    RSuperellipse rSuperellipse = RSuperellipse.fromLTRBAndCorners(
      left, // left
      radius * 1.3, // top
      diameter * 0.96, // right  (left + width)
      bottom * 1.26, // bottom (top + height)
      topLeft: Radius.circular(20),
      bottomRight: Radius.circular(20),
      topRight: Radius.circular(20),
      bottomLeft: Radius.circular(20),
    );
    Paint rSuper = Paint()
      ..style = PaintingStyle.stroke
      ..color = Color.lerp(
        const Color.fromARGB(255, 130, 55, 14),
        const Color.fromARGB(255, 98, 182, 75),
        animationValue * 2,
      )!
      ..strokeWidth = 0.7;

    final borderPath = Path()..addRSuperellipse(rSuperellipse);

    final PathMetrics metrics = borderPath.computeMetrics();
    for (final metric in metrics) {
      const double longDash = 12; // الخط الطويل
      const double shortDash = 4; // الخط القصير
      const double space = 5; // الفراغ

      double distance = 0;
      bool isLong = true; // بالتناوب

      while (distance < metric.length) {
        double dash = isLong ? longDash : shortDash;

        canvas.drawPath(metric.extractPath(distance, distance + dash), rSuper);

        distance += dash + space;
        isLong = !isLong; // بدّل
      }
    }
    final timerArcPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = diameter * 0.008
      ..shader = LinearGradient(
        colors: [
          const Color(0xff77A1D3),
          const Color(0xffE684AE),
          const Color(0xff79CBCA),
        ],
        tileMode: TileMode.mirror,
      ).createShader(Rect.fromCircle(center: timerCenter, radius: timerRadius))
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..strokeWidth = 3.3;

    canvas.drawArc(
      Rect.fromCircle(center: timerCenter, radius: timerRadius),
      -pi / 2,
      pi * 2 * answersValue,
      false,
      timerArcPaint,
    );

    int time = (answersValue * 16).toInt();
    TextPainter textPainter = TextPainter(
      text: TextSpan(
        text: '$time',
        style: TextStyle(
          color: answersValue < 0.35 ? Colors.red : Colors.white,
          fontSize: diameter * 0.029,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
      textScaler: TextScaler.linear(1.3),
    )..layout();

    textPainter.paint(
      canvas,
      Offset(
        timerCenter.dx - (textPainter.width / 2),
        timerCenter.dy - (textPainter.height / 2),
      ),
    );
    double startX = spacing * 1.4;
    double startY = spacing * 1.1;
    double currentX = startX;
    double currentY = startY;

    for (int i = 0; i < questionsLength; i++) {
      if (currentX > diameter * 0.95 && i > 0) {
        currentX = startX;
        currentY += spacing;
      }

      double x = currentX;
      double y = currentY;

      bool isAnswered = i < circleColors.length;
      bool isJustAnswered = i == circleColors.length - 1;

      if (isAnswered) {
        if (isJustAnswered) {
          canvas.drawArc(
            Rect.fromCircle(center: Offset(x, y), radius: radius),
            -pi / 2,
            2 * pi * animationValue,
            true,
            linePaint..color = circleColors[i],
          );
        } else {
          canvas.drawCircle(
            Offset(x, y),
            radius,
            linePaint..color = circleColors[i],
          );
        }
      }

      currentX += spacing;
    }
  }

  @override
  bool shouldRepaint(covariant QuizPainter oldDelegate) {
    return oldDelegate.animationValue != animationValue ||
        oldDelegate.answersValue != answersValue ||
        oldDelegate.isCorrect != isCorrect ||
        oldDelegate.selectedIndex != selectedIndex ||
        oldDelegate.circleColors.length != circleColors.length;
  }
}
