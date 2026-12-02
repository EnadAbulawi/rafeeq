import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';

class RafeeqSplashView extends StatelessWidget {
  const RafeeqSplashView({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Semantics(
                image: true,
                label: 'أيقونة رفيق',
                child: const SizedBox.square(
                  dimension: 88,
                  child: CustomPaint(painter: _RafeeqMark()),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'رَفِيق',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class _RafeeqMark extends CustomPainter {
  const _RafeeqMark();
  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 108, size.height / 108);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(0, 0, 108, 108),
        const Radius.circular(24),
      ),
      Paint()..color = AppColors.forest,
    );
    final book = Path()
      ..moveTo(54, 37)
      ..cubicTo(45, 31, 35, 31, 27, 35)
      ..lineTo(27, 72)
      ..cubicTo(36, 68, 45, 69, 54, 75)
      ..cubicTo(63, 69, 72, 68, 81, 72)
      ..lineTo(81, 35)
      ..cubicTo(73, 31, 63, 31, 54, 37)
      ..lineTo(54, 75)
      ..moveTo(35, 43)
      ..lineTo(45, 44)
      ..moveTo(35, 52)
      ..lineTo(45, 53)
      ..moveTo(63, 44)
      ..lineTo(73, 43)
      ..moveTo(63, 53)
      ..lineTo(73, 52);
    canvas.drawPath(
      book,
      Paint()
        ..color = AppColors.sand
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(covariant _RafeeqMark oldDelegate) => false;
}
