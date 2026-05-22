import 'dart:async';
import 'package:flutter/material.dart';

class TradingPlans extends StatefulWidget {
  final bool showHeader;
  const TradingPlans({super.key, this.showHeader = true});

  @override
  State<TradingPlans> createState() => _TradingPlansState();
}

class _TradingPlansState extends State<TradingPlans> {
  int index = 0;
  Timer? timer;

  final plans = const [
    PlanData("DELTA", "₹15K / month", "1", true, Color(0xff38bdf8)),
    PlanData("GAMMA", "₹21K / month", "3", false, Color(0xffff7043)),
    PlanData("BETA", "₹25K / month", "4", true, Color(0xff4ade80)),
    PlanData("ALPHA", "₹28K / month", "5", true, Color(0xfffbbf24)),
    PlanData("SIGMA", "Custom Pricing", "15", true, Color(0xfff472b6)),
  ];

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    timer?.cancel();
    timer = Timer.periodic(const Duration(seconds: 5), (t) {
      if (mounted) {
        setState(() {
          index = (index + 1) % plans.length;
        });
      }
    });
  }

  void _handleSwipe(DragEndDetails details) {
    if (details.primaryVelocity == null) return;

    if (details.primaryVelocity! < 0) {
      setState(() {
        index = (index + 1) % plans.length;
      });
    } else if (details.primaryVelocity! > 0) {
      setState(() {
        index = (index - 1 + plans.length) % plans.length;
      });
    }
    _startTimer();
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> cardStack = List.generate(plans.length, (i) {
      int relPos = i - index;
      if (relPos < -1) relPos += plans.length;
      if (relPos > plans.length - 2) relPos -= plans.length;

      return _PositionedCard(
        key: ValueKey(plans[i].title),
        relPos: relPos,
        plan: plans[i],
      );
    });

    cardStack.sort((a, b) {
      final aPos = (a as _PositionedCard).relPos;
      final bPos = (b as _PositionedCard).relPos;

      int getPriority(int p) {
        if (p == 0) return 10;
        if (p == 1) return 9;
        if (p == -1) return 8;
        return 7 - p.abs();
      }

      return getPriority(aPos).compareTo(getPriority(bPos));
    });

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.showHeader) ...[
          const SizedBox(height: 110),
          const Center(
            child: Text(
              "TRADING PLANS",
              style: TextStyle(
                color: Color(0xff0f172a),
                fontSize: 28,
                fontWeight: FontWeight.w900,
                letterSpacing: 2,
              ),
            ),
          ),
          const SizedBox(height: 30),
        ],

        GestureDetector(
          onHorizontalDragEnd: _handleSwipe,
          behavior: HitTestBehavior.opaque,
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.0, end: 1.0),
            duration: const Duration(milliseconds: 2000),
            curve: Curves.easeInOutQuart,
            builder: (context, value, child) => Transform.translate(
              offset: Offset(0, 40 * (1 - value)),
              child: Opacity(opacity: value, child: child),
            ),
            child: SizedBox(
              height: 440,
              child: Stack(
                clipBehavior: Clip.none,
                children: cardStack,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _PositionedCard extends StatelessWidget {
  final int relPos;
  final PlanData plan;

  const _PositionedCard({super.key, required this.relPos, required this.plan});

  @override
  Widget build(BuildContext context) {
    double left, right, opacity, rotation, scale;

    if (relPos == 0) {
      left = 20.0;
      right = 20.0;
      opacity = 1.0;
      rotation = 0.0;
      scale = 1.0;
    } else if (relPos > 0) {
      left = 20.0 + (relPos * 48.0);
      right = 20.0 - (relPos * 48.0);
      opacity = relPos > 2 ? 0.0 : 0.9;
      rotation = relPos * -0.12;
      scale = 1.0 - (relPos * 0.06);
    } else {
      left = -290.0;
      right = 330.0;
      opacity = 0.6;
      rotation = 0.08;
      scale = 0.9;
    }

    return AnimatedPositioned(
      duration: const Duration(milliseconds: 1200),
      curve: Curves.easeInOutQuart,
      top: 35,
      bottom: 35,
      left: left,
      right: right,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 800),
        opacity: opacity,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 1200),
          curve: Curves.easeInOutQuart,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.001)
            ..rotateY(rotation)
            ..scale(scale),
          alignment: Alignment.centerLeft,
          child: PlanCard(
            plan: plan,
            isFront: relPos == 0,
          ),
        ),
      ),
    );
  }
}

class PlanData {
  final String title;
  final String price;
  final String strategies;
  final bool remote;
  final Color accentColor;
  const PlanData(this.title, this.price, this.strategies, this.remote, this.accentColor);
}

class PlanCard extends StatelessWidget {
  final PlanData plan;
  final bool isFront;

  const PlanCard({super.key, required this.plan, this.isFront = true});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(32),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: plan.accentColor.withOpacity(isFront ? 0.15 : 0.05),
            blurRadius: 20,
            offset: const Offset(10, 8),
          ),
        ],
        border: Border.all(
          color: isFront ? plan.accentColor.withOpacity(0.5) : Colors.black.withOpacity(0.05),
          width: 2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                plan.title,
                style: const TextStyle(
                  fontSize: 26,
                  color: Color(0xff0f172a),
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.5,
                ),
              ),
              Icon(Icons.workspace_premium_rounded, color: plan.accentColor, size: 24),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            plan.price,
            style: TextStyle(
              fontSize: 18,
              color: plan.accentColor,
              fontWeight: FontWeight.w900,
            ),
          ),
          const Divider(height: 20, color: Colors.black12),

          _buildFeature(Icons.auto_awesome_rounded, "Fully Automated AI", plan.accentColor),
          _buildFeature(Icons.speed_rounded, "AWS High Speed Server", plan.accentColor),
          _buildFeature(Icons.person_2_rounded, "WhatsApp Alerts", plan.accentColor),
          if (plan.remote) _buildFeature(Icons.support_agent_rounded, "Priority Support", plan.accentColor),
          _buildFeature(Icons.layers_rounded, "Strategies: ${plan.strategies}", plan.accentColor),

          const Spacer(),

          Container(
            width: double.infinity,
            height: 48,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              gradient: LinearGradient(
                colors: [
                  plan.accentColor,
                  plan.accentColor.withBlue(200).withGreen(150),
                ],
              ),
              boxShadow: [
                BoxShadow(
                  color: plan.accentColor.withOpacity(0.4),
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                )
              ],
            ),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              onPressed: isFront ? () {} : null,
              child: const Text(
                "ACTIVATE PLAN",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.2,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildFeature(IconData icon, String text, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(icon, color: color, size: 14),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: const Color(0xff334155),
                fontSize: 13,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
