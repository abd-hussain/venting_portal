import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:venting_portal/theme/app_colors.dart';

/// Venting heart / face mark used on the login brand panel.
class VentingLogoMark extends StatelessWidget {
  const VentingLogoMark({this.size = 72, super.key});

  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _VentingLogoPainter()),
    );
  }
}

class _VentingLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.shortestSide / 120;
    canvas
      ..save()
      ..translate(size.width / 2, size.height / 2)
      ..scale(scale);

    final heartPath = _heartPath();

    final glowPaint = Paint()
      ..color = AppColors.glow.withValues(alpha: 0.35)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 16);
    canvas.drawPath(heartPath, glowPaint);

    final fillPaint = Paint()
      ..shader = ui.Gradient.linear(
        const Offset(-40, -45),
        const Offset(40, 50),
        AppColors.brandGradient,
        const [0.0, 0.45, 1.0],
      );
    canvas.drawPath(heartPath, fillPaint);

    final facePaint = Paint()
      ..color = const Color(0xFF1A0B2E).withValues(alpha: 0.92)
      ..style = PaintingStyle.fill;
    canvas.drawPath(_facePath(), facePaint);

    final dots = [
      const Offset(6, -4),
      const Offset(18, -4),
      const Offset(30, -4),
    ];
    final dotPaint = Paint()..color = AppColors.primaryLight;
    for (final offset in dots) {
      canvas.drawCircle(offset, 3.2, dotPaint);
    }

    canvas.restore();
  }

  Path _heartPath() {
    final path = Path();
    path.moveTo(0, 28);
    path.cubicTo(-48, -8, -38, -48, -12, -42);
    path.cubicTo(-4, -40, 0, -30, 0, -24);
    path.cubicTo(0, -30, 4, -40, 12, -42);
    path.cubicTo(38, -48, 48, -8, 0, 28);
    path.close();
    return path;
  }

  Path _facePath() {
    final path = Path();
    path.addOval(const Rect.fromLTWH(-22, -18, 44, 40));
    return path;
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
