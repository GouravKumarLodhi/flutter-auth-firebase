import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:nextera_infotech/Home/widgets/TradingPlans.dart';
import 'package:nextera_infotech/Home/widgets/trading_banner.dart';
import 'package:nextera_infotech/Home/widgets/home_widgets.dart';
import 'package:nextera_infotech/Home/widgets/testimonials_section.dart';
import 'package:nextera_infotech/Home/widgets/faq_section.dart';
import 'package:nextera_infotech/Home/widgets/why_choose.dart';
import 'package:nextera_infotech/Home/widgets/premium_join_cta.dart';

class Home extends StatefulWidget {
  final bool isActive;
  const Home({super.key, this.isActive = false});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> with TickerProviderStateMixin {
  late AnimationController _mainController;
  late AnimationController _pulseController;
  late AnimationController _needleController;
  late List<Animation<double>> _staggeredAnimations;

  @override
  void initState() {
    super.initState();
    _initAnimations();
    if (widget.isActive) {
      _mainController.forward();
      _needleController.forward();
    }
  }

  void _initAnimations() {
    _mainController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2500),
    );

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _needleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );

    _staggeredAnimations = List.generate(
      15,
      (index) => CurvedAnimation(
        parent: _mainController,
        curve: Interval(
          0.05 * index,
          math.min(0.05 * index + 0.7, 1.0),
          curve: Curves.easeInOutCubic,
        ),
      ),
    );
  }

  @override
  void didUpdateWidget(Home oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isActive && !oldWidget.isActive) {
      _mainController.reset();
      _mainController.forward();
      _needleController.reset();
      _needleController.forward();
    }
  }

  @override
  void dispose() {
    _mainController.dispose();
    _pulseController.dispose();
    _needleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              _animateWidget(index: 0, child: _buildAdvancedStatusLine()),
              const SizedBox(height: 8),
              _animateWidget(index: 1, child: const TradingBanner()),
              const SizedBox(height: 8),
              _animateWidget(index: 2, child: const CustomSectionTitle("NETWORK STATUS")),
              _animateWidget(index: 3, child: _buildImprovedNetworkStats()),
              const SizedBox(height: 4),
              _animateWidget(index: 4, child: const CustomSectionTitle("PLAN")),
              _animateWidget(index: 5, child: const SizedBox(
                height: 440,
                child: TradingPlans(showHeader: false),
              )),
              _animateWidget(index: 6, child: const CustomSectionTitle("FREE DEMO")),
              _animateWidget(index: 7, child: const PremiumJoinCTA()),
              const SizedBox(height: 2),
              _animateWidget(index: 8, child: const CustomSectionTitle("WHAT OUR USERS SAY")),
              _animateWidget(index: 9, child: const TestimonialsStack()),
              const SizedBox(height: 2),
              _animateWidget(index: 10, child: const CustomSectionTitle("FREQUENTLY ASKED QUESTIONS")),
              _animateWidget(index: 11, child: const FAQSection()),
              const SizedBox(height: 8),
              _animateWidget(index: 12, child: const WhyChooseUsSection()),
              const SizedBox(height: 108),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImprovedNetworkStats() {
    return Row(
      children: [
        Expanded(child: CyberStatCard(label: "LIVE NODES", value: "142", icon: Icons.hub_rounded, color: Colors.green)),
        const SizedBox(width: 12),
        Expanded(child: CyberStatCard(label: "LATENCY", value: "0.6ms", icon: Icons.bolt_rounded, color: Colors.cyan)),
        const SizedBox(width: 12),
        Expanded(child: CyberStatCard(label: "SUCCESS", value: "99.9%", icon: Icons.verified_user_rounded, color: const Color(0xFFEC4899))),
      ],
    );
  }

  Widget _buildAdvancedStatusLine() {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildStatusBadge("NODE: 0x2A4F", Colors.green),
            const SizedBox(width: 15),
            Container(width: 1, height: 15, color: Colors.black.withOpacity(0.05)),
            const SizedBox(width: 15),
            const Text(
              "SECURE ENCRYPTION ACTIVE",
              style: TextStyle(
                color: Color(0xFF6366F1),
                fontSize: 10,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.5
              )
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          height: 1,
          width: 140,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.transparent,
                const Color(0xFF6366F1).withOpacity(0.2),
                Colors.transparent
              ]
            )
          )
        ),
      ],
    );
  }

  Widget _buildStatusBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.15))
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildLiveDot(color),
          const SizedBox(width: 8),
          Text(
            text,
            style: TextStyle(
              color: color,
              fontSize: 9,
              fontWeight: FontWeight.w900,
              letterSpacing: 1
            )
          ),
        ],
      ),
    );
  }

  Widget _buildLiveDot(Color color) {
    return AnimatedBuilder(
      animation: _pulseController,
      builder: (context, child) => Container(
        width: 6, height: 6,
        decoration: BoxDecoration(
          color: color,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.4),
              blurRadius: 6 * _pulseController.value,
              spreadRadius: 2 * _pulseController.value
            )
          ]
        ),
      ),
    );
  }

  Widget _animateWidget({required int index, required Widget child}) {
    return AnimatedBuilder(
      animation: _staggeredAnimations[index],
      builder: (context, child) {
        final value = _staggeredAnimations[index].value;
        return Opacity(
          opacity: value.clamp(0.0, 1.0),
          child: Transform.translate(
            offset: Offset(0, 40 * (1 - value).clamp(0.0, 1.0)),
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}
