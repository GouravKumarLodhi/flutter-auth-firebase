import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nextera_infotech/Bubblebackground/bubble_background.dart';
import 'package:nextera_infotech/Login_signup/register_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> with TickerProviderStateMixin {
  final PageController _pageController = PageController();
  late AnimationController _rotateController;
  int _currentPage = 0;

  final List<Map<String, dynamic>> _onboardingData = [
    {
      "title": "AI-Driven Financial Growth",
      "subtitle":
          "Harness the power of NextEra's advanced AI to automate your trading strategies with surgical precision.",
      "icon": Icons.rocket_launch_rounded,
      "color": const Color(0xFF6366F1),
    },
    {
      "title": "Global Market Intelligence",
      "subtitle":
          "Our sophisticated systems scan global liquidity and trends in real-time, ensuring you never miss a profitable move.",
      "icon": Icons.analytics_rounded,
      "color": const Color(0xFFEC4899),
    },
    {
      "title": "Secure Institutional Infrastructure",
      "subtitle":
          "Trade with confidence. We provide a robust, transparent, and highly secure environment tailored for performance.",
      "icon": Icons.verified_user_rounded,
      "color": const Color(0xFF6366F1),
    },
  ];

  @override
  void initState() {
    super.initState();
    _rotateController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 15),
    )..repeat();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _rotateController.dispose();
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
          children: [
            const BubbleBackground(),
            _buildBackgroundDesign(),
            SafeArea(
              child: Column(
                children: [
                  _buildTopBar(),
                  Expanded(
                    child: PageView.builder(
                      controller: _pageController,
                      onPageChanged: (index) {
                        setState(() {
                          _currentPage = index;
                        });
                      },
                      itemCount: _onboardingData.length,
                      itemBuilder: (context, index) {
                        return _buildPageContent(index);
                      },
                    ),
                  ),
                  _buildBottomBar(),
                ],
              ),
            ),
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
          left: -50,
          child: Container(
            width: 300,
            height: 300,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF6366F1).withValues(alpha: 0.02),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _currentPage > 0
              ? IconButton(
                  onPressed: () => _pageController.previousPage(
                      duration: const Duration(milliseconds: 300),
                      curve: Curves.easeInOut),
                  icon: const Icon(Icons.arrow_back_ios_new_rounded,
                      color: Color(0xFF1E293B), size: 20),
                )
              : const SizedBox(width: 48),
          TextButton(
            onPressed: () => _finishOnboarding(),
            child: Text(
              "SKIP",
              style: TextStyle(
                color: const Color(0xFF1E293B).withValues(alpha: 0.4),
                fontWeight: FontWeight.w800,
                fontSize: 13,
                letterSpacing: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPageContent(int index) {
    final data = _onboardingData[index];
    final themeColor = data["color"] as Color;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Refined Circular Illustration Section
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: 1.0),
            key: ValueKey(index),
            duration: const Duration(milliseconds: 800),
            builder: (context, value, child) {
              return Transform.translate(
                offset: Offset(0, 30 * (1 - value)),
                child: Opacity(opacity: value, child: child),
              );
            },
            child: Stack(
              alignment: Alignment.center,
              children: [
                // 1. Technical Rotating Border (The Ring the user requested)
                RotationTransition(
                  turns: _rotateController,
                  child: Container(
                    width: 240,
                    height: 240,
                    child: CustomPaint(
                      painter: OnboardingRingPainter(color: themeColor),
                    ),
                  ),
                ),
                // 2. Subtle outer glow fill
                Container(
                  width: 180,
                  height: 180,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: themeColor.withValues(alpha: 0.03),
                  ),
                ),
                // 3. Main white circle with icon
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: themeColor.withValues(alpha: 0.12),
                        blurRadius: 30,
                        spreadRadius: 2,
                        offset: const Offset(0, 10),
                      ),
                    ],
                    border: Border.all(color: themeColor.withValues(alpha: 0.05)),
                  ),
                  child: Icon(
                    data["icon"],
                    size: 55,
                    color: themeColor,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 60),
          // Clean Professional Title
          Text(
            data["title"],
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Color(0xFF1E293B),
              fontSize: 28,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.5,
              height: 1.2,
            ),
          ),
          const SizedBox(height: 18),
          // Subtitle with better color balance
          Text(
            data["subtitle"],
            textAlign: TextAlign.center,
            style: TextStyle(
              color: const Color(0xFF1E293B).withValues(alpha: 0.5),
              fontSize: 15,
              height: 1.6,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar() {
    final currentColor = _onboardingData[_currentPage]["color"] as Color;
    final isLastPage = _currentPage == _onboardingData.length - 1;

    return Padding(
      padding: const EdgeInsets.fromLTRB(40, 0, 40, 40),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Premium Indicators
          Row(
            children: List.generate(
              _onboardingData.length,
              (index) => AnimatedContainer(
                duration: const Duration(milliseconds: 400),
                margin: const EdgeInsets.only(right: 10),
                height: 6,
                width: _currentPage == index ? 24 : 6,
                decoration: BoxDecoration(
                  color: _currentPage == index
                      ? currentColor
                      : const Color(0xFFE2E8F0),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ),
          // Action Button
          GestureDetector(
            onTap: () {
              if (_currentPage < _onboardingData.length - 1) {
                _pageController.nextPage(
                  duration: const Duration(milliseconds: 600),
                  curve: Curves.easeOutQuart,
                );
              } else {
                _finishOnboarding();
              }
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              height: 58,
              padding: const EdgeInsets.symmetric(horizontal: 28),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF1E293B).withValues(alpha: 0.2),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Text(
                    isLastPage ? "GET STARTED" : "NEXT",
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 13,
                      letterSpacing: 1,
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Icon(
                    Icons.arrow_forward_rounded,
                    color: Colors.white,
                    size: 18,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _finishOnboarding() {
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            const RegisterScreen(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 800),
      ),
    );
  }
}

// Custom Painter for the technical "Border Ring" the user described
class OnboardingRingPainter extends CustomPainter {
  final Color color;
  OnboardingRingPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withValues(alpha: 0.2)
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // Draw arcs to create a technical border look
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), 0, math.pi / 2, false, paint);
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), math.pi, math.pi / 2, false, paint);
    
    // Tiny dots at arc ends
    final dotPaint = Paint()..color = color.withValues(alpha: 0.4)..style = PaintingStyle.fill;
    for (var i = 0; i < 4; i++) {
      double angle = i * (math.pi / 2);
      canvas.drawCircle(
        Offset(center.dx + radius * math.cos(angle), center.dy + radius * math.sin(angle)),
        2.5,
        dotPaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
