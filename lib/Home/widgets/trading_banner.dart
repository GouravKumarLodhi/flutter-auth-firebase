import 'dart:ui';
import 'package:flutter/material.dart';

class TradingBanner extends StatefulWidget {
  const TradingBanner({super.key});

  @override
  State<TradingBanner> createState() => _TradingBannerState();
}

class _TradingBannerState extends State<TradingBanner> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late List<Animation<double>> _animations;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );

    _animations = List.generate(10, (index) {
      return Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: _controller,
          curve: Interval(
            (0.05 * index).clamp(0.0, 1.0),
            (0.05 * index + 0.6).clamp(0.0, 1.0),
            curve: Curves.easeOutQuart,
          ),
        ),
      );
    });

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildAnimatedWrapper(int index, Widget child) {
    return AnimatedBuilder(
      animation: _animations[index],
      builder: (context, child) {
        final value = _animations[index].value;
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 20 * (1 - value)),
            child: child,
          ),
        );
      },
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    return _buildAnimatedWrapper(0, Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(35),
        border: Border.all(color: const Color(0xFF6366F1).withOpacity(0.12), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6366F1).withOpacity(0.06),
            blurRadius: 40,
            offset: const Offset(0, 20),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(35),
        child: Stack(
          children: [
            // Futuristic Grid Background Pattern
            Positioned.fill(
              child: Opacity(
                opacity: 0.03,
                child: CustomPaint(painter: GridPatternPainter()),
              ),
            ),
            
            // Decorative Glows
            Positioned(
              top: -60,
              right: -60,
              child: Container(
                width: 180,
                height: 180,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [const Color(0xFF6366F1).withOpacity(0.15), Colors.transparent],
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(28),
              child: Column(
                children: [
                  Row(
                    children: [
                      // 1. Upgraded Icon Box
                      _buildAnimatedWrapper(1, Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF6366F1), Color(0xFF4F46E5)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF6366F1).withOpacity(0.3),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            )
                          ],
                        ),
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            const Icon(Icons.auto_awesome_rounded, color: Colors.white, size: 38),
                            // Subtle pulse ring inside
                            _buildInnerPulseRing(),
                          ],
                        ),
                      )),
                      const SizedBox(width: 20),

                      // 2. Text Content Header
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildAnimatedWrapper(2, Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: const Color(0xFFEC4899).withOpacity(0.1),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: const Color(0xFFEC4899).withOpacity(0.2)),
                              ),
                              child: const Text(
                                "QUANTUM V3.0",
                                style: TextStyle(
                                  color: Color(0xFFEC4899),
                                  fontSize: 9,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 1.5,
                                ),
                              ),
                            )),
                            const SizedBox(height: 10),
                            _buildAnimatedWrapper(3, const Text(
                              "AI POWERED\nTRADING CORE",
                              style: TextStyle(
                                color: Color(0xFF1E293B),
                                fontSize: 24,
                                fontWeight: FontWeight.w900,
                                height: 1.1,
                                letterSpacing: -0.8,
                              ),
                            )),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 25),

                  // 3. Descriptive Text
                  _buildAnimatedWrapper(4, const Text(
                    "Experience institutional-grade liquidity analysis and micro-second execution powered by our neural network infrastructure.",
                    style: TextStyle(
                      color: Color(0xFF475569),
                      fontSize: 14,
                      height: 1.6,
                      fontWeight: FontWeight.w500,
                    ),
                  )),
                  const SizedBox(height: 30),

                  // 4. Enhanced Status Bar
                  _buildAnimatedWrapper(5, Container(
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF8FAFC),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
                    ),
                    child: Row(
                      children: [
                        _buildStatusDot(),
                        const SizedBox(width: 12),
                        const Expanded(
                          child: Text(
                            "QUANTUM ENCRYPTION SHIELD ACTIVE",
                            style: TextStyle(
                              color: Color(0xFF1E293B),
                              fontSize: 10,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 0.8,
                            ),
                          ),
                        ),
                        const Icon(Icons.verified_user_rounded, size: 16, color: Color(0xFF10B981)),
                      ],
                    ),
                  )),
                  const SizedBox(height: 35),

                  // 5. Professional Dashboard Stats
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(child: _buildAnimatedWrapper(6, _buildModernStat("ACCURACY", "99.8%", Icons.bolt_rounded, Colors.cyan))),
                      _buildVerticalDivider(),
                      Expanded(child: _buildAnimatedWrapper(7, _buildModernStat("LATENCY", "0.4ms", Icons.speed_rounded, Colors.orange))),
                      _buildVerticalDivider(),
                      Expanded(child: _buildAnimatedWrapper(8, _buildModernStat("STABILITY", "100%", Icons.shield_rounded, Colors.green))),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ));
  }

  Widget _buildInnerPulseRing() {
    return Container(
      width: 65,
      height: 65,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white.withOpacity(0.2), width: 1),
      ),
    );
  }

  Widget _buildStatusDot() {
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(
        color: const Color(0xFF10B981),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(color: const Color(0xFF10B981).withOpacity(0.4), blurRadius: 10, spreadRadius: 2),
        ],
      ),
    );
  }

  Widget _buildModernStat(String label, String value, IconData icon, Color color) {
    return Column(
      children: [
        Icon(icon, color: color.withOpacity(0.7), size: 18),
        const SizedBox(height: 8),
        Text(
          value,
          style: const TextStyle(color: Color(0xFF1E293B), fontSize: 18, fontWeight: FontWeight.w900, letterSpacing: -0.5),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(color: const Color(0xFF1E293B).withOpacity(0.4), fontSize: 9, fontWeight: FontWeight.w800, letterSpacing: 1),
        ),
      ],
    );
  }

  Widget _buildVerticalDivider() {
    return Container(
      width: 1.5,
      height: 40,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.transparent, const Color(0xFFE2E8F0), Colors.transparent],
        ),
      ),
    );
  }
}

class GridPatternPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF6366F1)
      ..strokeWidth = 0.5;

    const spacing = 20.0;
    for (double i = 0; i < size.width; i += spacing) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
    }
    for (double i = 0; i < size.height; i += spacing) {
      canvas.drawLine(Offset(0, i), Offset(size.width, i), paint);
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
