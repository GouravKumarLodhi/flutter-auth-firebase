import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nextera_infotech/Bubblebackground/bubble_background.dart';
import 'package:nextera_infotech/Onboarding/onboarding_screen.dart';

class Splacescreen extends StatefulWidget {
  const Splacescreen({super.key});

  @override
  State<Splacescreen> createState() => _SplacescreenState();
}

class _SplacescreenState extends State<Splacescreen> with TickerProviderStateMixin {
  late AnimationController _mainController;
  late AnimationController _rotateController;
  late AnimationController _pulseController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _fadeAnimation;
  late Animation<double> _textFadeAnimation;

  @override
  void initState() {
    super.initState();

    _mainController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    );

    _rotateController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.0, 0.7, curve: Curves.easeOutBack),
      ),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.0, 0.5, curve: Curves.easeIn),
      ),
    );

    _textFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.6, 1.0, curve: Curves.easeIn),
      ),
    );

    _mainController.forward();

    Future.delayed(const Duration(seconds: 4), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) => const OnboardingScreen(),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(opacity: animation, child: child);
            },
            transitionDuration: const Duration(milliseconds: 1000),
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _mainController.dispose();
    _rotateController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFFFAFAFA),
        body: Stack(
          alignment: Alignment.center,
          children: [
            const BubbleBackground(),
            _buildBackgroundDesign(),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildAnimatedLogoSection(),
                const SizedBox(height: 60),
                _buildTextSection(),
              ],
            ),
            _buildBottomStatus(),
          ],
        ),
      ),
    );
  }

  Widget _buildBackgroundDesign() {
    return Stack(
      children: [
        Positioned(
          top: -100,
          right: -80,
          child: Container(
            width: 350,
            height: 350,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  const Color(0xFF6366F1).withValues(alpha: 0.06),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 50,
          left: -100,
          child: Container(
            width: 400,
            height: 400,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  const Color(0xFFEC4899).withValues(alpha: 0.04),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAnimatedLogoSection() {
    return AnimatedBuilder(
      animation: _mainController,
      builder: (context, child) {
        return Opacity(
          opacity: _fadeAnimation.value.clamp(0.0, 1.0),
          child: Transform.scale(
            scale: _scaleAnimation.value,
            child: child,
          ),
        );
      },
      child: Stack(
        alignment: Alignment.center,
        children: [
          RotationTransition(
            turns: _rotateController,
            child: CustomPaint(
              size: const Size(200, 200),
              painter: TechnicalRingPainter(),
            ),
          ),
          AnimatedBuilder(
            animation: _pulseController,
            builder: (context, child) {
              return Container(
                width: 140 + (20 * _pulseController.value),
                height: 140 + (20 * _pulseController.value),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFF6366F1).withValues(alpha: (0.05 * (1 - _pulseController.value)).clamp(0.0, 1.0)),
                ),
              );
            },
          ),
          Container(
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF6366F1).withValues(alpha: 0.12),
                  blurRadius: 30,
                  spreadRadius: 2,
                  offset: const Offset(0, 10),
                )
              ],
              border: Border.all(color: const Color(0xFF6366F1).withValues(alpha: 0.05)),
            ),
            child: Image.asset(
              "assets/logo.png",
              width: 85,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextSection() {
    return AnimatedBuilder(
      animation: _mainController,
      builder: (context, child) {
        double textOpacity = (_mainController.value > 0.6) 
            ? ((_mainController.value - 0.6) / 0.4).clamp(0.0, 1.0) 
            : 0.0;
        return Opacity(
          opacity: textOpacity,
          child: Transform.translate(
            offset: Offset(0, 20 * (1 - _textFadeAnimation.value)),
            child: child,
          ),
        );
      },
      child: Column(
        children: [
          const Text(
            "NextEra Infotech",
            style: TextStyle(
              color: Color(0xFF1E293B),
              fontSize: 28,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            "QUANTUM ENGINE V3.0",
            style: TextStyle(
              color: const Color(0xFF6366F1).withValues(alpha: 0.7),
              fontSize: 11,
              letterSpacing: 4,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomStatus() {
    return Positioned(
      bottom: 70,
      child: AnimatedBuilder(
        animation: _mainController,
        builder: (context, child) {
          double statusOpacity = (_mainController.value > 0.7) 
              ? ((_mainController.value - 0.7) / 0.3).clamp(0.0, 1.0) 
              : 0.0;
          return Opacity(
            opacity: statusOpacity,
            child: child,
          );
        },
        child: Column(
          children: [
            Container(
              width: 180,
              height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFFE2E8F0),
                borderRadius: BorderRadius.circular(10),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: const LinearProgressIndicator(
                  backgroundColor: Colors.transparent,
                  valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF6366F1)),
                ),
              ),
            ),
            const SizedBox(height: 35),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFFE2E8F0)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.02),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  )
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.verified_user_rounded, size: 16, color: Color(0xFF10B981)),
                  const SizedBox(width: 10),
                  Text(
                    "SECURE TRADING ECOSYSTEM",
                    style: TextStyle(
                      color: const Color(0xFF1E293B).withValues(alpha: 0.6),
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TechnicalRingPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF6366F1).withValues(alpha: 0.2)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), 0, math.pi / 3, false, paint);
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), math.pi, math.pi / 3, false, paint);
    
    final dotPaint = Paint()..color = const Color(0xFF6366F1).withValues(alpha: 0.4)..style = PaintingStyle.fill;
    canvas.drawCircle(
      Offset(center.dx + radius * math.cos(math.pi / 3), center.dy + radius * math.sin(math.pi / 3)),
      3,
      dotPaint,
    );
    canvas.drawCircle(
      Offset(center.dx + radius * math.cos(math.pi * 1.33), center.dy + radius * math.sin(math.pi * 1.33)),
      3,
      dotPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
