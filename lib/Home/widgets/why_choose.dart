import 'dart:async';
import 'package:flutter/material.dart';

class WhyChooseUsSection extends StatefulWidget {
  const WhyChooseUsSection({super.key});

  @override
  State<WhyChooseUsSection> createState() => _WhyChooseUsSectionState();
}

class _WhyChooseUsSectionState extends State<WhyChooseUsSection> {
  final ScrollController _scrollController = ScrollController();
  Timer? _timer;

  final List<Map<String, dynamic>> features = [
    {"icon": Icons.auto_awesome_rounded, "title": "AI Execution", "desc": "Proprietary algorithms for precise entries.", "color": const Color(0xff6366F1)},
    {"icon": Icons.security_outlined, "title": "Zero Breach", "desc": "Bank-grade encryption for capital safety.", "color": const Color(0xff10B981)},
    {"icon": Icons.insights_rounded, "title": "Live Insights", "desc": "Real-time analytics across global markets.", "color": const Color(0xffF59E0B)},
    {"icon": Icons.headset_mic_outlined, "title": "Priority Help", "desc": "Dedicated managers for your trading bot.", "color": const Color(0xffEC4899)},
    {"icon": Icons.rocket_launch_rounded, "title": "Low Latency", "desc": "Executing orders in micro-seconds.", "color": const Color(0xff3B82F6)},
    {"icon": Icons.verified_user_rounded, "title": "Compliant", "desc": "Full compliance with broker protocols.", "color": const Color(0xff14B8A6)},
    {"icon": Icons.query_stats_rounded, "title": "Growth ROI", "desc": "Strategically built for consistent returns.", "color": const Color(0xff8B5CF6)},
    {"icon": Icons.hub_rounded, "title": "Terminal Sync", "desc": "Connect multiple broker accounts instantly.", "color": const Color(0xffF97316)},
    {"icon": Icons.cloud_sync_rounded, "title": "Cloud Hybrid", "desc": "Reliable 99.9% uptime cloud architecture.", "color": const Color(0xff06B6D4)},
    {"icon": Icons.science_rounded, "title": "Backtested", "desc": "Tested with 10+ years of historical data.", "color": const Color(0xffD946EF)},
    {"icon": Icons.bolt_rounded, "title": "Instant Exit", "desc": "Smart auto-exit models to protect profits.", "color": const Color(0xffE11D48)},
    {"icon": Icons.api_rounded, "title": "Open API", "desc": "Seamless integration for advanced traders.", "color": const Color(0xff64748B)},
  ];

  @override
  void initState() {
    super.initState();
    _startAutoScroll();
  }

  void _startAutoScroll() {
    _timer = Timer.periodic(const Duration(milliseconds: 30), (timer) {
      if (_scrollController.hasClients) {
        double next = _scrollController.offset + 0.6;
        if (next >= _scrollController.position.maxScrollExtent) {
          _scrollController.jumpTo(0);
        } else {
          _scrollController.jumpTo(next);
        }
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "WHY NEXTERA?",
                style: TextStyle(
                  color: Color(0xff6366F1),
                  fontSize: 12,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 2,
                ),
              ),
              SizedBox(height: 8),
              Text(
                "The Engine of Your Growth",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
                  color: Color(0xFF0F172A),
                  height: 1.1,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 25),
        SizedBox(
          height: 200, // Increased to prevent overflow on larger font settings
          child: ListView.builder(
            controller: _scrollController,
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: features.length * 100,
            itemBuilder: (context, index) {
              final item = features[index % features.length];
              final color = item["color"] as Color;
              return _buildModernCard(item, color);
            },
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  Widget _buildModernCard(Map<String, dynamic> item, Color color) {
    return Container(
      width: 240,
      margin: const EdgeInsets.only(left: 20, bottom: 15, top: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: const Color(0xFFF1F5F9), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.06),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: Stack(
          children: [
            Positioned(
              right: -20,
              top: -20,
              child: CircleAvatar(
                radius: 50,
                backgroundColor: color.withOpacity(0.03),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    height: 44,
                    width: 44,
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(item["icon"], color: color, size: 24),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    item["title"],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item["desc"],
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      color: const Color(0xFF64748B),
                      fontWeight: FontWeight.w500,
                      height: 1.4,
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
