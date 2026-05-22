import 'dart:math';
import 'package:flutter/material.dart';

class BubbleBackground extends StatefulWidget {
  const BubbleBackground({super.key});

  @override
  State<BubbleBackground> createState() => _BubbleBackgroundState();
}

class _BubbleBackgroundState extends State<BubbleBackground> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 25),
      vsync: this,
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFFFAFAFA),
                Color(0xFFF1F5F9),
                Color(0xFFE2E8F0),
              ],
            ),
          ),
          child: Stack(
            children: [
              // Richer blobs for depth
              _PositionedBlob(
                color: const Color(0xFF6366F1).withValues(alpha: 0.06),
                top: -100,
                left: -100,
                size: 400,
                animation: _controller,
                offset: 0,
              ),
              _PositionedBlob(
                color: const Color(0xFFEC4899).withValues(alpha: 0.04),
                bottom: 50,
                right: -100,
                size: 500,
                animation: _controller,
                offset: pi,
              ),
              _PositionedBlob(
                color: const Color(0xFF6366F1).withValues(alpha: 0.03),
                top: 300,
                right: -50,
                size: 300,
                animation: _controller,
                offset: pi / 2,
              ),
              CustomPaint(
                size: Size.infinite,
                painter: TradingProPainter(animationValue: _controller.value),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _PositionedBlob extends StatelessWidget {
  final Color color;
  final double? top, bottom, left, right;
  final double size;
  final Animation<double> animation;
  final double offset;

  const _PositionedBlob({
    required this.color,
    this.top,
    this.bottom,
    this.left,
    this.right,
    required this.size,
    required this.animation,
    required this.offset,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        double move = sin(animation.value * 2 * pi + offset) * 30;
        return Positioned(
          top: top != null ? top! + move : null,
          bottom: bottom != null ? bottom! - move : null,
          left: left != null ? left! - move : null,
          right: right != null ? right! + move : null,
          child: Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  color,
                  color.withValues(alpha: 0),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class TradingProPainter extends CustomPainter {
  final double animationValue;
  TradingProPainter({required this.animationValue});

  @override
  void paint(Canvas canvas, Size size) {
    _drawGrid(canvas, size);
    _drawPriceWaves(canvas, size);
  }

  void _drawGrid(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF6366F1).withValues(alpha: 0.02)
      ..strokeWidth = 0.5;

    double spacing = 80;
    for (double i = 0; i < size.width; i += spacing) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
    }
    for (double i = 0; i < size.height; i += spacing) {
      canvas.drawLine(Offset(0, i), Offset(size.width, i), paint);
    }
  }

  void _drawPriceWaves(Canvas canvas, Size size) {
    _drawWave(canvas, size, 0.45, const Color(0xFF6366F1).withValues(alpha: 0.04), 100, 0.5);
    _drawWave(canvas, size, 0.75, const Color(0xFFEC4899).withValues(alpha: 0.03), 140, 0.4);
  }

  void _drawWave(Canvas canvas, Size size, double yOffsetMult, Color color, double amplitude, double speed) {
    final path = Path();
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2
      ..strokeCap = StrokeCap.round;

    double yBase = size.height * yOffsetMult;
    
    path.moveTo(0, yBase);
    for (double x = 0; x <= size.width; x += 4) {
      double angle = (x / size.width * 2 * pi * 1.2) + (animationValue * 2 * pi * speed);
      double y = yBase + sin(angle) * amplitude;
      path.lineTo(x, y);
    }
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(TradingProPainter oldDelegate) => true;
}
