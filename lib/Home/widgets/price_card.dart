import 'dart:async';
import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';

class PriceCard extends StatefulWidget {
  final bool isActive;
  const PriceCard({super.key, this.isActive = false});

  @override
  State<PriceCard> createState() => _PriceCardState();
}

class _PriceCardState extends State<PriceCard> with TickerProviderStateMixin {
  late AnimationController _mainController;
  late AnimationController _bgRotationController;
  late AnimationController _pulseController;
  late AnimationController _floatController;
  late List<Animation<double>> _staggeredAnimations;

  String _terminalText = "";
  final String _fullTerminalText =
      "Monitor live trades, control strategies, and manage PriceCardrithmic executions seamlessly from a single dashboard.";
  Timer? _terminalTimer;

  @override
  void initState() {
    super.initState();
    _initControllers();
    if (widget.isActive) _startEverything();
  }

  void _initControllers() {
    _mainController = AnimationController(vsync: this, duration: const Duration(milliseconds: 1500));
    _bgRotationController = AnimationController(vsync: this, duration: const Duration(seconds: 30))..repeat();
    _pulseController = AnimationController(vsync: this, duration: const Duration(seconds: 2))..repeat(reverse: true);
    _floatController = AnimationController(vsync: this, duration: const Duration(seconds: 4))..repeat(reverse: true);

    _staggeredAnimations = List.generate(
      10,
          (index) => CurvedAnimation(
        parent: _mainController,
        curve: Interval(0.05 * index, math.min(0.05 * index + 0.5, 1.0), curve: Curves.easeOutQuart),
      ),
    );
  }

  @override
  void didUpdateWidget(PriceCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isActive && !oldWidget.isActive) _startEverything();
  }

  void _startEverything() {
    _mainController.reset();
    _mainController.forward();
    _terminalText = "";
    _terminalTimer?.cancel();
    _startTerminalEffect();
  }

  void _startTerminalEffect() {
    int index = 0;
    _terminalTimer = Timer.periodic(const Duration(milliseconds: 30), (timer) {
      if (index < _fullTerminalText.length) {
        if (mounted) setState(() { _terminalText += _fullTerminalText[index]; index++; });
      } else {
        timer.cancel();
      }
    });
  }

  @override
  void dispose() {
    _mainController.dispose();
    _bgRotationController.dispose();
    _pulseController.dispose();
    _floatController.dispose();
    _terminalTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [
            const SizedBox(height: 140),
            _animateWidget(index: 0, child: _buildHeader()),
            const SizedBox(height: 12),
            _animateWidget(index: 1, child: _buildTerminalLine()),
            const SizedBox(height: 30),
            _animateWidget(index: 2, child: _buildMainDashboardCard()),
            const SizedBox(height: 25),
            _animateWidget(index: 3, child: _buildStatsSection()),
            const SizedBox(height: 30),
            _animateWidget(index: 4, child: _buildSectionLabel("INTELLIGENCE MODULES")),
            const SizedBox(height: 15),
            _animateWidget(index: 5, child: _buildAdvancedFeatureCard(
              icon: Icons.psychology_outlined,
              title: "Advanced PriceCard Strategies",
              subtitle: "Quantitative Alpha Models",
              desc: "Utilize institutional-grade strategies like Mean Reversion and Momentum.",
              accent: const Color(0xff49a7da),
            )),
            const SizedBox(height: 16),
            _animateWidget(index: 6, child: _buildAdvancedFeatureCard(
              icon: Icons.auto_graph_rounded,
              title: "PriceCard Trading Core",
              subtitle: "HFT Execution & Liquidity",
              desc: "Execute trades with AI-driven liquidity analysis and institutional footprints.",
              accent: Colors.deepPurpleAccent,
            )),
            const SizedBox(height: 140),
          ],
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
          opacity: value,
          child: Transform.translate(offset: Offset(0, 30 * (1 - value)), child: child),
        );
      },
      child: child,
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        const Text(
            "PriceCard PANEL",
            style: TextStyle(
                color: Color(0xff0f172a),
                fontSize: 24,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.5,
                fontFamily: 'monospace'
            )
        ),
        const SizedBox(height: 6),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ScaleTransition(
                scale: Tween(begin: 0.8, end: 1.2).animate(_pulseController),
                child: Container(
                    width: 8, height: 8,
                    decoration: BoxDecoration(
                        color: const Color(0xff49a7da),
                        shape: BoxShape.circle,
                        boxShadow: [BoxShadow(color: const Color(0xff49a7da).withOpacity(0.4), blurRadius: 8)]
                    )
                )
            ),
            const SizedBox(width: 8),
            const Text(
                "NEXTERA QUANTUM V3.0",
                style: TextStyle(
                    color: Color(0xff49a7da),
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.8
                )
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTerminalLine() {
    return Center(
        child: Text(
            _terminalText,
            textAlign: TextAlign.center,
            style: TextStyle(
                color: const Color(0xff64748b),
                fontSize: 12,
                fontFamily: 'monospace',
                height: 1.4
            )
        )
    );
  }

  Widget _buildMainDashboardCard() {
    return AnimatedBuilder(
      animation: _floatController,
      builder: (context, child) => Transform.translate(offset: Offset(0, 8 * math.sin(_floatController.value * math.pi)), child: child),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(28),
            color: Colors.white,
            border: Border.all(color: const Color(0xff49a7da).withOpacity(0.12)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.04),
                blurRadius: 20,
                offset: const Offset(0, 10),
              )
            ]
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Column(
            children: [
              Transform.rotate(
                  angle: _bgRotationController.value * 2 * math.pi,
                  child: const Icon(Icons.blur_on_rounded, color: Color(0xff49a7da), size: 36)
              ),
              const SizedBox(height: 16),
              const Text(
                  "Client Panel",
                  style: TextStyle(
                      color: Color(0xff0f172a),
                      fontSize: 20,
                      fontWeight: FontWeight.bold
                  )
              ),
              const SizedBox(height: 10),
              Text(
                  "Portfolio monitoring and trade execution from a single dashboard.",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: const Color(0xff64748b), fontSize: 15, height: 1.4)
              ),
              const SizedBox(height: 24),
              _buildButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildButton() {
    return Container(
      width: double.infinity,
      height: 54,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: const LinearGradient(colors: [Color(0xff49a7da), Color(0xff1e40af)]),
          boxShadow: [BoxShadow(color: const Color(0xff49a7da).withOpacity(0.4), blurRadius: 15, offset: const Offset(0, 6))]
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {},
          borderRadius: BorderRadius.circular(16),
          child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.bolt_rounded, color: Colors.white, size: 22),
                SizedBox(width: 10),
                Text("CONNECT TO CLIENT PANEL", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 14)),
                SizedBox(width: 10),
                Icon(Icons.arrow_forward_ios_rounded, color: Colors.white70, size: 16)
              ]
          ),
        ),
      ),
    );
  }

  Widget _buildStatsSection() {
    return Row(children: [
      _buildStatCard("MONTHLY ROI", "+24.8%", Icons.trending_up, Colors.blueAccent),
      const SizedBox(width: 16),
      _buildStatCard("SUCCESS RATE", "92%", Icons.verified_user_outlined, Colors.green),
    ]);
  }

  Widget _buildStatCard(String label, String value, IconData icon, Color color) {
    return Expanded(
        child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: color.withOpacity(0.1)),
                boxShadow: [
                  BoxShadow(
                    color: color.withOpacity(0.05),
                    blurRadius: 15,
                    offset: const Offset(0, 6),
                  )
                ]
            ),
            child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(icon, color: color, size: 24),
                  const SizedBox(height: 12),
                  Text(
                      value,
                      style: TextStyle(color: Color(0xff0f172a), fontSize: 22, fontWeight: FontWeight.w900)
                  ),
                  Text(
                      label,
                      style: TextStyle(color: const Color(0xff64748b), fontSize: 11, fontWeight: FontWeight.bold)
                  )
                ]
            )
        )
    );
  }

  Widget _buildSectionLabel(String text) {
    return Row(
        children: [
          Container(width: 4, height: 16, color: const Color(0xff49a7da)),
          const SizedBox(width: 10),
          Text(
              text,
              style: const TextStyle(
                  color: Color(0xff0f172a),
                  fontSize: 14,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.8
              )
          )
        ]
    );
  }

  Widget _buildAdvancedFeatureCard({required IconData icon, required String title, required String subtitle, required String desc, required Color accent}) {
    return Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: accent.withOpacity(0.1)),
            boxShadow: [
              BoxShadow(
                color: accent.withOpacity(0.04),
                blurRadius: 15,
                offset: const Offset(0, 6),
              )
            ]
        ),
        child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: accent, size: 28),
              const SizedBox(width: 18),
              Expanded(
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                            title,
                            style: const TextStyle(color: Color(0xff0f172a), fontSize: 19, fontWeight: FontWeight.bold)
                        ),
                        Text(
                            subtitle,
                            style: TextStyle(color: accent, fontSize: 13, fontWeight: FontWeight.bold)
                        ),
                        const SizedBox(height: 12),
                        Text(
                            desc,
                            style: TextStyle(color: const Color(0xff64748b), fontSize: 14, height: 1.4)
                        )
                      ]
                  )
              )
            ]
        )
    );
  }
}
