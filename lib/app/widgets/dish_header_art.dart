// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import '../data/models/kitchen_models.dart';

/// Pure-Flutter dish header art with warm gradients, subtle geometric motifs, and category icon.
class DishHeaderArt extends StatelessWidget {
  const DishHeaderArt({
    super.key,
    required this.category,
    this.height = 112,
    this.borderRadius = const BorderRadius.vertical(top: Radius.circular(16)),
    this.badge,
    this.trailingAction,
  });

  final DishCategory category;
  final double height;
  final BorderRadius borderRadius;
  final Widget? badge;
  final Widget? trailingAction;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: <Widget>[
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                  colors: <Color>[
                    category.softColor,
                    category.accentColor.withValues(alpha: 0.22),
                  ],
                ),
              ),
            ),
            CustomPaint(
              painter: _CulinaryMotifPainter(accentColor: category.accentColor),
            ),
            Center(
              child: Container(
                width: height * 0.52,
                height: height * 0.52,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.88),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: category.accentColor.withValues(alpha: 0.25),
                    width: 1.5,
                  ),
                ),
                child: Icon(
                  category.icon,
                  size: height * 0.28,
                  color: category.accentColor,
                ),
              ),
            ),
            if (badge != null)
              Positioned(
                top: 10,
                right: 10,
                child: badge!,
              ),
            if (trailingAction != null)
              Positioned(
                top: 6,
                left: 6,
                child: trailingAction!,
              ),
          ],
        ),
      ),
    );
  }
}

class _CulinaryMotifPainter extends CustomPainter {
  const _CulinaryMotifPainter({required this.accentColor});

  final Color accentColor;

  @override
  void paint(Canvas canvas, Size size) {
    final ringPaint = Paint()
      ..color = accentColor.withValues(alpha: 0.12)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;

    final fillPaint = Paint()
      ..color = accentColor.withValues(alpha: 0.08)
      ..style = PaintingStyle.fill;

    // Subtle plate arcs
    canvas.drawCircle(
      Offset(size.width * 0.85, size.height * 0.2),
      size.height * 0.45,
      ringPaint,
    );
    canvas.drawCircle(
      Offset(size.width * 0.15, size.height * 0.85),
      size.height * 0.35,
      fillPaint,
    );

    // Subtle herb leaf accents
    final leafPath = Path()
      ..moveTo(size.width * 0.18, size.height * 0.32)
      ..quadraticBezierTo(
        size.width * 0.24,
        size.height * 0.18,
        size.width * 0.30,
        size.height * 0.30,
      )
      ..quadraticBezierTo(
        size.width * 0.24,
        size.height * 0.38,
        size.width * 0.18,
        size.height * 0.32,
      );
    canvas.drawPath(leafPath, fillPaint);
  }

  @override
  bool shouldRepaint(covariant _CulinaryMotifPainter oldDelegate) {
    return oldDelegate.accentColor != accentColor;
  }
}
