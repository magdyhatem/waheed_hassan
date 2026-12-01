import 'package:flutter/material.dart';

class EmptyCartIllustration extends StatelessWidget {
  final double size;

  const EmptyCartIllustration({super.key, this.size = 200});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _EmptyCartPainter()),
    );
  }
}

class _EmptyCartPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final trailDotPaint = Paint()
      ..color = const Color(0xFFB0B9C6)
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final leafFill = Paint()
      ..color = const Color(0xFF6B7280)
      ..style = PaintingStyle.fill;

    // Draw leaf 1
    final leaf1 = Path()
      ..moveTo(w * 0.52, h * 0.23)
      ..quadraticBezierTo(w * 0.58, h * 0.20, w * 0.60, h * 0.24)
      ..quadraticBezierTo(w * 0.55, h * 0.28, w * 0.52, h * 0.23);
    canvas.drawPath(leaf1, leafFill);

    // Draw leaf 2
    final leaf2 = Path()
      ..moveTo(w * 0.63, h * 0.22)
      ..quadraticBezierTo(w * 0.69, h * 0.25, w * 0.66, h * 0.30)
      ..quadraticBezierTo(w * 0.61, h * 0.27, w * 0.63, h * 0.22);
    canvas.drawPath(leaf2, leafFill);

    // Dotted curved motion paths
    final dotPositions = [
      Offset(w * 0.44, h * 0.33),
      Offset(w * 0.48, h * 0.32),
      Offset(w * 0.52, h * 0.30),
      Offset(w * 0.56, h * 0.30),
      Offset(w * 0.60, h * 0.31),
      Offset(w * 0.64, h * 0.32),
      Offset(w * 0.68, h * 0.33),
      Offset(w * 0.45, h * 0.29),
      Offset(w * 0.48, h * 0.27),
      Offset(w * 0.51, h * 0.28),
      Offset(w * 0.58, h * 0.29),
    ];
    for (final pt in dotPositions) {
      canvas.drawCircle(pt, 1.4, trailDotPaint);
    }

    // Small action sparks around cart top left
    final sparkPaint = Paint()
      ..color = const Color(0xFF2C3E50)
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
      Offset(w * 0.33, h * 0.26),
      Offset(w * 0.33, h * 0.23),
      sparkPaint,
    );
    canvas.drawLine(
      Offset(w * 0.30, h * 0.28),
      Offset(w * 0.28, h * 0.26),
      sparkPaint,
    );
    canvas.drawLine(
      Offset(w * 0.37, h * 0.28),
      Offset(w * 0.39, h * 0.26),
      sparkPaint,
    );

    // 2. Base ground shadow line
    final shadowPaint = Paint()
      ..color = const Color(0xFF4A5568)
      ..strokeWidth = 3.5
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(w * 0.20, h * 0.77),
      Offset(w * 0.64, h * 0.77),
      shadowPaint,
    );

    // Small floating bubble dots
    canvas.drawCircle(
      Offset(w * 0.28, h * 0.69),
      3.0,
      Paint()
        ..color = const Color(0xFF4A5568)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2,
    );
    canvas.drawCircle(
      Offset(w * 0.24, h * 0.74),
      2.2,
      Paint()
        ..color = const Color(0xFF4A5568)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.8,
    );

    // 3. Shopping Cart Wireframe
    final cartPaint = Paint()
      ..color = const Color(0xFF4A5568)
      ..strokeWidth = 3.5
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    // Handle and main basket outline
    final cartPath = Path()
      // Handle
      ..moveTo(w * 0.19, h * 0.35)
      ..lineTo(w * 0.32, h * 0.35)
      // Back sloping line
      ..lineTo(w * 0.35, h * 0.65)
      // Bottom rack
      ..lineTo(w * 0.67, h * 0.65)
      // Front upward sloping line
      ..lineTo(w * 0.72, h * 0.40)
      // Top rim of basket
      ..lineTo(w * 0.25, h * 0.40);
    canvas.drawPath(cartPath, cartPaint);

    // Vertical bars inside cart basket
    final barFill = Paint()
      ..color = const Color(0xFFB0B9C6)
      ..style = PaintingStyle.fill;

    // 3 rounded vertical bars
    final barWidth = w * 0.038;
    final barHeight = h * 0.16;
    final rrect1 = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.43, h * 0.44, barWidth, barHeight),
      const Radius.circular(6),
    );
    final rrect2 = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.51, h * 0.44, barWidth, barHeight),
      const Radius.circular(6),
    );
    final rrect3 = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.59, h * 0.44, barWidth, barHeight),
      const Radius.circular(6),
    );
    canvas.drawRRect(rrect1, barFill);
    canvas.drawRRect(rrect2, barFill);
    canvas.drawRRect(rrect3, barFill);

    // Cart Wheels
    final wheelPaint = Paint()
      ..color = const Color(0xFF4A5568)
      ..style = PaintingStyle.fill;
    final innerWheelPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final leftWheel = Offset(w * 0.33, h * 0.76);
    final midWheel = Offset(w * 0.41, h * 0.76);
    final rightWheel = Offset(w * 0.55, h * 0.76);
    final farRightWheel = Offset(w * 0.63, h * 0.76);

    for (final center in [leftWheel, midWheel, rightWheel, farRightWheel]) {
      canvas.drawCircle(center, 6.0, wheelPaint);
      canvas.drawCircle(center, 2.5, innerWheelPaint);
    }

    // 4. Overlapping "X" Badge on the bottom-right of the cart
    final badgeCenter = Offset(w * 0.67, h * 0.63);
    final badgeRadius = w * 0.11;

    // Outer circle background (white with dark rim)
    final badgeBgPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    final badgeBorderPaint = Paint()
      ..color = const Color(0xFF4A5568)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0;

    canvas.drawCircle(badgeCenter, badgeRadius, badgeBgPaint);
    canvas.drawCircle(badgeCenter, badgeRadius, badgeBorderPaint);

    // Red/Coral "X" inside circle
    final xPaint = Paint()
      ..color = const Color(0xFFFF6B6B)
      ..strokeWidth = 6.0
      ..strokeCap = StrokeCap.round;

    final xArm = badgeRadius * 0.46;
    canvas.drawLine(
      badgeCenter - Offset(xArm, xArm),
      badgeCenter + Offset(xArm, xArm),
      xPaint,
    );
    canvas.drawLine(
      badgeCenter - Offset(-xArm, xArm),
      badgeCenter + Offset(-xArm, xArm),
      xPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
