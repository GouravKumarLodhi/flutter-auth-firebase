import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

class FAQSection extends StatefulWidget {
  const FAQSection({super.key});

  @override
  State<FAQSection> createState() => _FAQSectionState();
}

class _FAQSectionState extends State<FAQSection> {
  PageController? _faqController;
  Timer? _faqTimer;
  // Use a large initial index for infinite-like scrolling
  late int _faqIndex;
  static const int _infiniteFactor = 10000;

  final List<Map<String, dynamic>> _faqs = [
    {
      "q": "What is Algo Trading?",
      "a": "Algo trading uses automated pre-programmed instructions to execute orders based on variables like time, price, and volume.",
      "icon": Icons.auto_graph_rounded
    },
    {
      "q": "Is my investment safe?",
      "a": "Yes, we use advanced risk management and secure encryption to ensure your capital is managed with high safety standards.",
      "icon": Icons.security_rounded
    },
    {
      "q": "What is the minimum capital?",
      "a": "The minimum capital starts from ₹15,000, depending on the strategy and plan you choose.",
      "icon": Icons.account_balance_wallet_rounded
    },
    {
      "q": "How to withdraw profits?",
      "a": "Profits can be withdrawn directly to your linked bank account within 24-48 working hours.",
      "icon": Icons.payments_rounded
    },
    {
      "q": "Do I need trading knowledge?",
      "a": "No, our system is fully automated. You just need to set up your account and the AI handles the rest.",
      "icon": Icons.psychology_rounded
    },
    {
      "q": "Which brokers are supported?",
      "a": "We support major Indian brokers like Zerodha, Angel One, Alice Blue, and Upstox via API integration.",
      "icon": Icons.business_center_rounded
    },
    {
      "q": "Is there a monthly fee?",
      "a": "We offer both subscription-based models and profit-sharing models. Check the pricing section for details.",
      "icon": Icons.receipt_long_rounded
    },
    {
      "q": "What is the expected ROI?",
      "a": "While markets are subject to risk, our historical data shows a consistent range of 5-12% monthly returns.",
      "icon": Icons.trending_up_rounded
    },
    {
      "q": "Can I stop anytime?",
      "a": "Yes, you have full control. You can pause or stop the trading bot instantly with a single click.",
      "icon": Icons.stop_circle_rounded
    },
    {
      "q": "Is it legal in India?",
      "a": "Yes, algo trading is fully legal in India and is widely used by institutional and retail traders.",
      "icon": Icons.gavel_rounded
    },
    {
      "q": "How does the AI work?",
      "a": "Our AI analyzes real-time market data, technical indicators, and news sentiment to make high-probability trades.",
      "icon": Icons.memory_rounded
    },
    {
      "q": "What is Risk Management?",
      "a": "Every trade has pre-defined stop-loss and take-profit levels to protect your capital from major fluctuations.",
      "icon": Icons.health_and_safety_rounded
    },
    {
      "q": "Can I use my strategy?",
      "a": "Currently, we offer curated expert strategies, but custom strategy deployment is available for Pro users.",
      "icon": Icons.settings_suggest_rounded
    },
    {
      "q": "Is there a mobile app?",
      "a": "Yes, you can monitor your trades and manage your account through our Android and iOS applications.",
      "icon": Icons.smartphone_rounded
    },
    {
      "q": "How to get support?",
      "a": "Our support team is available 24/7 via WhatsApp, email, and live chat within the dashboard.",
      "icon": Icons.support_agent_rounded
    },
    {
      "q": "Are there tax implications?",
      "a": "Trading profits are typically taxed as Short Term Capital Gains or Business Income. Consult your CA.",
      "icon": Icons.account_balance_rounded
    },
    {
      "q": "Is paper trading available?",
      "a": "Yes, we highly recommend using our 'Demo Mode' to test strategies with virtual money before going live.",
      "icon": Icons.science_rounded
    },
    {
      "q": "Any hidden charges?",
      "a": "No, we maintain full transparency. Brokerage and STT are charged by your broker as usual.",
      "icon": Icons.visibility_off_rounded
    },
    {
      "q": "Can I link multiple accounts?",
      "a": "Yes, our 'Multi-Terminal' feature allows you to manage multiple broker accounts from one dashboard.",
      "icon": Icons.group_work_rounded
    },
    {
      "q": "Do you have a referral program?",
      "a": "Yes! Earn up to 20% commission on the subscription fees of users you refer to our platform.",
      "icon": Icons.card_giftcard_rounded
    },
  ];

  @override
  void initState() {
    super.initState();
    _faqIndex = _faqs.length * _infiniteFactor ~/ 2;
    _faqController = PageController(
      viewportFraction: 0.78, // Reduced fraction to show more of side cards
      initialPage: _faqIndex,
    );
    _startAutoScroll();
  }

  void _startAutoScroll() {
    _faqTimer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (_faqController!.hasClients) {
        _faqIndex++;
        _faqController!.animateToPage(
          _faqIndex,
          duration: const Duration(milliseconds: 1000),
          curve: Curves.easeInOutCubic,
        );
      }
    });
  }

  @override
  void dispose() {
    _faqTimer?.cancel();
    _faqController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 280,
      child: PageView.builder(
        controller: _faqController,
        clipBehavior: Clip.none, // Allow cards to bleed into viewport
        onPageChanged: (index) => setState(() => _faqIndex = index),
        itemBuilder: (context, index) {
          final realIndex = index % _faqs.length;
          final faq = _faqs[realIndex];

          return AnimatedBuilder(
            animation: _faqController!,
            builder: (context, child) {
              double pageOffset = 0;
              if (_faqController!.position.haveDimensions) {
                pageOffset = _faqController!.page! - index;
              } else {
                pageOffset = _faqIndex.toDouble() - index;
              }

              // Scale effect for center focus
              double scale = (1 - (pageOffset.abs() * 0.15)).clamp(0.8, 1.0);
              
              // Y Translation (Deck effect)
              double ty = pageOffset.abs() * 20;
              
              // Rotation effect for more dynamic feel
              double rotation = pageOffset * -0.05;

              return Transform(
                alignment: Alignment.center,
                transform: Matrix4.identity()
                  ..setEntry(3, 2, 0.001)
                  ..translate(0.0, ty)
                  ..scale(scale)
                  ..rotateZ(rotation),
                child: child,
              );
            },
            child: _FlipCard(
              question: faq["q"],
              answer: faq["a"],
              icon: faq["icon"],
            ),
          );
        },
      ),
    );
  }
}

class _FlipCard extends StatefulWidget {
  final String question;
  final String answer;
  final IconData icon;

  const _FlipCard({
    required this.question,
    required this.answer,
    required this.icon,
  });

  @override
  State<_FlipCard> createState() => _FlipCardState();
}

class _FlipCardState extends State<_FlipCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool isFront = true;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
  }

  void flip() {
    if (isFront) {
      _controller.forward();
    } else {
      _controller.reverse();
    }
    setState(() => isFront = !isFront);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: flip,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final angle = _controller.value * pi;
          return Transform(
            alignment: Alignment.center,
            transform: Matrix4.identity()
              ..setEntry(3, 2, 0.001)
              ..rotateY(angle),
            child: angle < pi / 2
                ? _buildFront()
                : Transform(
                    alignment: Alignment.center,
                    transform: Matrix4.rotationY(pi),
                    child: _buildBack(),
                  ),
          );
        },
      ),
    );
  }

  Widget _buildFront() {
    return _cardWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildIconBox(widget.icon),
              const Icon(Icons.touch_app_rounded,
                  color: Color(0xFF6366F1), size: 20),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFF6366F1).withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              "QUESTION",
              style: TextStyle(
                color: Color(0xFF6366F1),
                fontSize: 10,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            widget.question,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Color(0xFF1E293B),
              fontSize: 18,
              fontWeight: FontWeight.w900,
              height: 1.2,
            ),
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFF6366F1).withOpacity(0.05),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.lightbulb_outline_rounded,
                  size: 16,
                  color: const Color(0xFF6366F1).withOpacity(0.5),
                ),
                const SizedBox(width: 8),
                Text(
                  "Tap to reveal answer",
                  style: TextStyle(
                    color: const Color(0xFF1E293B).withOpacity(0.4),
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBack() {
    return _cardWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFFEC4899).withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              "ANSWER",
              style: TextStyle(
                color: Color(0xFFEC4899),
                fontSize: 10,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.5,
              ),
            ),
          ),
          const SizedBox(height: 15),
          Expanded(
            child: SingleChildScrollView(
              child: Text(
                widget.answer,
                style: const TextStyle(
                  color: Color(0xFF475569),
                  fontSize: 14,
                  height: 1.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _cardWrapper({required Widget child}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white, // pure white card
        borderRadius: BorderRadius.circular(30),

        border: Border.all(
          color: const Color(0xFFE5E7EB), // light neutral border
          width: 1.4,
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 40,
            offset: const Offset(0, 20),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _buildIconBox(IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFF6366F1).withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Icon(icon, color: const Color(0xFF6366F1), size: 24),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
