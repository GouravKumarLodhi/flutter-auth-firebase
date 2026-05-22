import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:nextera_infotech/Home/menu_screens/contact_us.dart';
import 'package:nextera_infotech/Home/menu_screens/profile_screen.dart';
import 'package:nextera_infotech/Home/menu_screens/kyc_screen.dart';
import 'package:nextera_infotech/Home/menu_screens/plan_screen.dart';
import 'package:nextera_infotech/Home/menu_screens/learn_patterns_screen.dart';
import 'package:nextera_infotech/Login_signup/login_screen.dart';

class CustomDrawer extends StatefulWidget {
  const CustomDrawer({super.key});

  @override
  State<CustomDrawer> createState() => _CustomDrawerState();
}

class _CustomDrawerState extends State<CustomDrawer> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double drawerWidth = MediaQuery.of(context).size.width * 0.85;

    return SizedBox(
      width: drawerWidth,
      child: Drawer(
        backgroundColor: Colors.transparent,
        elevation: 0,
        child: Stack(
          children: [
            BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      const Color(0xFFFAFAFA).withOpacity(0.98),
                      Colors.white.withOpacity(0.95),
                    ],
                  ),
                ),
              ),
            ),
            SafeArea(
              child: Column(
                children: [
                  Expanded(
                    child: ListView(
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
                      children: [
                        _buildAnimatedHeader(),
                        const SizedBox(height: 8),
                        _buildMenuLabel("ACCOUNT MANAGEMENT"),
                        _buildAnimatedItem(0, Icons.person_outline_rounded, "My Profile",
                                () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen()))),
                        _buildAnimatedItem(1, Icons.verified_user_outlined, "KYC Verification",
                                () => Navigator.push(context, MaterialPageRoute(builder: (_) => const KycScreen()))),
                        const SizedBox(height: 4),
                        _buildMenuLabel("FINANCE & TRADING"),
                        _buildAnimatedItem(2, Icons.workspace_premium_rounded, "Active Subscriptions",
                                () => Navigator.push(context, MaterialPageRoute(builder: (_) => const PlanScreen()))),
                        _buildAnimatedItem(3, Icons.menu_book_rounded, "Learning Center",
                                () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LearnPatternPage()))),
                        _buildAnimatedItem(4, Icons.headset_mic_outlined, "Contact Support",
                                () => Navigator.push(context, MaterialPageRoute(builder: (_) => SupportPage()))),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: _buildAnimatedItem(5, Icons.logout_rounded, "Sign Out", () {
                      Navigator.of(context).pushAndRemoveUntil(
                        MaterialPageRoute(builder: (_) => const LoginScreen()),
                            (route) => false,
                      );
                    }, isDanger: true),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, bottom: 8, top: 10),
      child: Text(
        text,
        style: const TextStyle(
          color: Color(0xFF6366F1),
          fontSize: 10,
          fontWeight: FontWeight.w900,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildAnimatedHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
        border: Border.all(color: const Color(0xFF6366F1).withOpacity(0.05)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFF6366F1).withOpacity(0.2), width: 1.5),
            ),
            child: CircleAvatar(
              radius: 25,
              backgroundColor: const Color(0xFF6366F1).withOpacity(0.1),
              child: const Icon(Icons.person_rounded, color: Color(0xFF6366F1), size: 22),
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Welcome back,",
                  style: TextStyle(color: Color(0xFF64748B), fontSize: 12, fontWeight: FontWeight.w500),
                ),
                Text(
                  "NextEra User",
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: const Color(0xFF1E293B),
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -0.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnimatedItem(int index, IconData icon, String title, VoidCallback onTap, {bool isDanger = false}) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final double start = 0.2 + (index * 0.08);
        final double opacity = CurvedAnimation(
          parent: _controller,
          curve: Interval(start.clamp(0.0, 1.0), (start + 0.4).clamp(0.0, 1.0), curve: Curves.easeOut),
        ).value;

        return Opacity(
          opacity: opacity,
          child: Transform.translate(
            offset: Offset(20 * (1 - opacity), 0),
            child: Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {
                    Navigator.pop(context);
                    onTap();
                  },
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 14),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: Colors.black.withOpacity(0.03)),
                      color: isDanger ? Colors.redAccent.withOpacity(0.05) : Colors.white,
                      boxShadow: [
                        if (!isDanger)
                          BoxShadow(
                            color: Colors.black.withOpacity(0.01),
                            blurRadius: 5,
                            offset: const Offset(0, 2),
                          )
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: isDanger ? Colors.redAccent.withOpacity(0.1) : const Color(0xFF6366F1).withOpacity(0.05),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(icon, color: isDanger ? Colors.redAccent : const Color(0xFF6366F1), size: 18),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Text(
                            title,
                            style: TextStyle(
                              color: isDanger ? Colors.redAccent : const Color(0xFF1E293B),
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Icon(Icons.chevron_right_rounded, color: const Color(0xFF1E293B).withOpacity(0.2), size: 18),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
