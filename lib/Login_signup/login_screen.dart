import 'dart:ui';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:nextera_infotech/Home/home_screen.dart';
import 'package:nextera_infotech/Bubblebackground/bubble_background.dart';
import 'package:nextera_infotech/Login_signup/register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with TickerProviderStateMixin {
  late AnimationController _mainController;
  late AnimationController _rotateController;
  late Animation<double> _panelAnimation;

  @override
  void initState() {
    super.initState();
    _mainController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    _rotateController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat();

    _panelAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _mainController,
        curve: const Interval(0.0, 0.8, curve: Curves.easeOutQuart),
      ),
    );

    _mainController.forward();
  }

  @override
  void dispose() {
    _mainController.dispose();
    _rotateController.dispose();
    super.dispose();
  }

  Widget _buildFadeIn(int index, Widget child) {
    return AnimatedBuilder(
      animation: _mainController,
      builder: (context, _) {
        final start = 0.4 + (index * 0.1);
        final opacity = CurvedAnimation(
          parent: _mainController,
          curve: Interval(start.clamp(0.0, 1.0), (start + 0.3).clamp(0.0, 1.0), curve: Curves.easeIn),
        ).value;
        
        return Opacity(
          opacity: opacity,
          child: Transform.translate(
            offset: Offset(0, 30 * (1 - opacity)),
            child: child,
          ),
        );
      },
      child: child,
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: const Color(0xFFFAFAFA),
        body: Stack(
          children: [
            const BubbleBackground(),
            SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Column(
                children: [
                  // 1. Header Section with Animated Branding
                  SizedBox(
                    height: size.height * 0.42,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 40),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          _buildFadeIn(0, Stack(
                            alignment: Alignment.center,
                            children: [
                              RotationTransition(
                                turns: _rotateController,
                                child: Container(
                                  width: 140,
                                  height: 140,
                                  child: CustomPaint(
                                    painter: AuthTechnicalRingPainter(color: const Color(0xFF6366F1)),
                                  ),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.all(18),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(0xFF6366F1).withOpacity(0.12),
                                      blurRadius: 30,
                                      spreadRadius: 5,
                                      offset: const Offset(0, 10),
                                    )
                                  ],
                                  border: Border.all(color: const Color(0xFF6366F1).withOpacity(0.05)),
                                ),
                                child: Image.asset("assets/logo.png", width: 65, height: 65),
                              ),
                            ],
                          )),
                          const SizedBox(height: 25),
                          _buildFadeIn(1, const Text(
                            "Welcome Back",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Color(0xFF1E293B),
                              fontSize: 32,
                              fontWeight: FontWeight.w900,
                              letterSpacing: -0.5,
                            ),
                             )),
                          const SizedBox(height: 10),
                          _buildFadeIn(2, Text(
                            "QUANTUM TRADING PLATFORM",
                            style: TextStyle(
                              color: const Color(0xFF6366F1).withOpacity(0.7),
                              fontSize: 11,
                              letterSpacing: 3,
                              fontWeight: FontWeight.w800,
                            ),
                          )),
                        ],
                      ),
                    ),
                  ),
                  
                  // 2. Premium Animated Card
                  AnimatedBuilder(
                    animation: _panelAnimation,
                    builder: (context, child) {
                      return Transform.translate(
                        offset: Offset(0, size.height * 0.6 * _panelAnimation.value),
                        child: Container(
                          constraints: BoxConstraints(minHeight: size.height * 0.58),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(45),
                              topRight: Radius.circular(45),
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.04),
                                blurRadius: 40,
                                offset: const Offset(0, -15),
                              )
                            ],
                          ),
                          padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 45),
                          child: child,
                        ),
                      );
                    },
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _buildFadeIn(3, _buildTextField("Email Access", "Enter your registered email", Icons.alternate_email_rounded)),
                        const SizedBox(height: 25),
                        _buildFadeIn(4, _buildTextField("Security Key", "••••••••", Icons.lock_person_rounded, isPassword: true)),
                        const SizedBox(height: 15),
                        _buildFadeIn(5, Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () {},
                            child: const Text(
                              "Recover Password?",
                              style: TextStyle(
                                color: Color(0xFF6366F1),
                                fontWeight: FontWeight.w700,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        )),
                        const SizedBox(height: 35),
                        _buildFadeIn(6, SizedBox(
                          width: double.infinity,
                          height: 60,
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFF6366F1).withOpacity(0.3),
                                  blurRadius: 20,
                                  offset: const Offset(0, 10),
                                )
                              ],
                            ),
                            child: ElevatedButton(
                              onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeScreen())),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF1E293B),
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                                elevation: 0,
                              ),
                              child: const Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text("SECURE LOGIN", style: TextStyle(fontSize: 14, fontWeight: FontWeight.w900, letterSpacing: 1.5)),
                                  SizedBox(width: 12),
                                  Icon(Icons.shield_rounded, size: 18),
                                ],
                              ),
                            ),
                          ),
                        )),
                        const SizedBox(height: 35),
                        _buildFadeIn(7, Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "New to NextEra? ",
                              style: TextStyle(color: const Color(0xFF1E293B).withOpacity(0.5), fontSize: 14, fontWeight: FontWeight.w500),
                            ),
                            GestureDetector(
                              onTap: () {
                                Navigator.push(context, MaterialPageRoute(builder: (_) => const RegisterScreen()));
                              },
                              child: const Text(
                                "Create Identity",
                                style: TextStyle(
                                  color: Color(0xFF6366F1),
                                  fontWeight: FontWeight.w800,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ],
                        )),
                      ],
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

  Widget _buildTextField(String label, String hint, IconData icon, {bool isPassword = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text(label, style: const TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.w800, fontSize: 13)),
        ),
        TextField(
          obscureText: isPassword,
          style: const TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.w600),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: const Color(0xFF1E293B).withOpacity(0.3)),
            prefixIcon: Icon(icon, color: const Color(0xFF6366F1), size: 20),
            filled: true,
            fillColor: const Color(0xFFF8FAFC),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18),
              borderSide: const BorderSide(color: Color(0xFF6366F1), width: 1.5),
            ),
            contentPadding: const EdgeInsets.symmetric(vertical: 18),
          ),
        ),
      ],
    );
  }
}

class AuthTechnicalRingPainter extends CustomPainter {
  final Color color;
  AuthTechnicalRingPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withOpacity(0.15)
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;

    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), 0, math.pi / 2, false, paint);
    canvas.drawArc(Rect.fromCircle(center: center, radius: radius), math.pi, math.pi / 2, false, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
