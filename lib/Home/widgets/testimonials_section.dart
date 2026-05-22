import 'dart:async';
import 'package:flutter/material.dart';

class TestimonialsStack extends StatefulWidget {
  const TestimonialsStack({super.key});

  @override
  State<TestimonialsStack> createState() => _TestimonialsStackState();
}

class _TestimonialsStackState extends State<TestimonialsStack> with TickerProviderStateMixin {
  int _currentIndex = 0;
  Timer? _timer;

  final List<Map<String, dynamic>> _testimonials = [
    {
      "name": "Arjun Sharma",
      "role": "Algo Trader Pro",
      "text": "\"The execution speed of NextEra's Quantum engine is truly institutional grade. It has completely automated my wealth growth.\"",
      "rating": 5,
      "color": const Color(0xFF6366F1),
    },
    {
      "name": "Priya Patel",
      "role": "Financial Analyst",
      "text": "\"Finally, a platform that understands risk management. The AI strategies are robust and very consistent.\"",
      "rating": 5,
      "color": const Color(0xFFEC4899),
    },
    {
      "name": "Rohan Gupta",
      "role": "Passive Investor",
      "text": "\"I don't have to watch charts anymore. The automated alerts and trade executions are flawless.\"",
      "rating": 5,
      "color": const Color(0xFF8B5CF6),
    },
    {
      "name": "Vikram Singh",
      "role": "Tech Investor",
      "text": "\"Great interface and even better performance. The support team is highly responsive and professional.\"",
      "rating": 4,
      "color": const Color(0xFF10B981),
    },
  ];

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (mounted) {
        setState(() {
          _currentIndex = (_currentIndex + 1) % _testimonials.length;
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    List<int> indices = List.generate(_testimonials.length, (i) => i);
    indices.sort((a, b) {
      int posA = _getPosition(a).abs();
      int posB = _getPosition(b).abs();
      return posB.compareTo(posA);
    });

    return Column(
      children: [
        GestureDetector(
          onHorizontalDragEnd: (details) {
            if (details.primaryVelocity! < 0) {
              setState(() => _currentIndex = (_currentIndex + 1) % _testimonials.length);
            } else if (details.primaryVelocity! > 0) {
              setState(() => _currentIndex = (_currentIndex - 1 + _testimonials.length) % _testimonials.length);
            }
            _startTimer();
          },
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 20),
            height: 360,
            width: double.infinity,
            child: Stack(
              alignment: Alignment.center,
              children: indices.map((index) => _buildAnimatedCard(index)).toList(),
            ),
          ),
        ),
        const SizedBox(height: 10),
        _buildIndicators(),
      ],
    );
  }

  int _getPosition(int index) {
    int position = index - _currentIndex;
    if (position < -(_testimonials.length / 2)) position += _testimonials.length;
    if (position > (_testimonials.length / 2)) position -= _testimonials.length;
    return position;
  }

  Widget _buildAnimatedCard(int index) {
    int position = _getPosition(index);

    double scale = 1.0;
    double translationX = 0.0;
    double translationY = 0.0;
    double opacity = 0.0;
    double rotation = 0.0;

    if (position == 0) {
      scale = 1.0;
      opacity = 1.0;
    } else if (position == 1) {
      scale = 0.96;
      translationX = -16.0;
      translationY = -12.0;
      rotation = -0.01;
      opacity = 1.0;
    } else if (position == -1 || (position == 2 && _testimonials.length > 2)) {
      scale = 0.96;
      translationX = 20.0;
      translationY = 20.0;
      rotation = 0.01;
      opacity = 1.0;
    }

    final data = _testimonials[index];
    final Color accentColor = data["color"];

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 800),
      curve: Curves.easeInOutCubic,
      opacity: opacity,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 800),
        curve: Curves.easeInOutCubic,
        transform: Matrix4.identity()
          ..translate(translationX, translationY)
          ..scale(scale)
          ..rotateZ(rotation),
        child: Container(
          width: MediaQuery.of(context).size.width * 0.84,
          height: 280,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(35),
            border: Border.all(color: const Color(0xFFF1F5F9), width: 2),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
              if (position == 0)
                BoxShadow(
                  color: accentColor.withOpacity(0.1),
                  blurRadius: 40,
                  offset: const Offset(0, 20),
                ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(35),
            child: Stack(
              children: [
                // Quote background decoration
                Positioned(
                  right: -10,
                  bottom: -10,
                  child: Icon(
                    Icons.format_quote_rounded,
                    size: 120,
                    color: accentColor.withOpacity(0.03),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Top Row: Client Review Badge
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: accentColor.withOpacity(0.08),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              "CLIENT REVIEW",
                              style: TextStyle(color: accentColor, fontSize: 8, fontWeight: FontWeight.w900, letterSpacing: 1),
                            ),
                          ),
                          const Icon(Icons.stars_rounded, color: Color(0xFFFFB800), size: 18),
                        ],
                      ),
                      const SizedBox(height: 20),
                      // Profile Section
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: LinearGradient(colors: [accentColor, accentColor.withOpacity(0.5)]),
                            ),
                            child: CircleAvatar(
                              radius: 24,
                              backgroundColor: Colors.white,
                              child: Text(data["name"][0], style: TextStyle(color: accentColor, fontWeight: FontWeight.w900, fontSize: 20)),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(data["name"], style: const TextStyle(color: Color(0xFF1E293B), fontSize: 16, fontWeight: FontWeight.w900, letterSpacing: -0.5)),
                                    const SizedBox(width: 5),
                                    const Icon(Icons.verified_rounded, color: Color(0xFF38BDF8), size: 16),
                                  ],
                                ),
                                Text(data["role"], style: TextStyle(color: const Color(0xFF64748B), fontSize: 11, fontWeight: FontWeight.w700)),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      // Star Ratings
                      Row(
                        children: List.generate(5, (i) => Icon(
                          Icons.star_rounded,
                          size: 18,
                          color: i < (data["rating"] as int) ? const Color(0xFFFFB800) : const Color(0xFFE2E8F0),
                        )),
                      ),
                      const SizedBox(height: 12),
                      // Testimonial Text
                      Expanded(
                        child: Text(
                          data["text"],
                          style: const TextStyle(
                            color: Color(0xFF475569),
                            fontSize: 14,
                            height: 1.6,
                            fontWeight: FontWeight.w500,
                            fontStyle: FontStyle.italic,
                          ),
                          overflow: TextOverflow.visible,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildIndicators() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(_testimonials.length, (index) {
        bool isActive = _currentIndex == index;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 400),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          height: 6,
          width: isActive ? 24 : 6,
          decoration: BoxDecoration(
            color: isActive ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0),
            borderRadius: BorderRadius.circular(10),
          ),
        );
      }),
    );
  }
}

