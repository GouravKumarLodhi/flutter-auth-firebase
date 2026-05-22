import 'dart:ui';
import 'package:flutter/material.dart';

class CyberStatCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  const CyberStatCard({
    super.key, 
    required this.label, 
    required this.value, 
    required this.icon,
    this.color = const Color(0xff49a7da),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: color.withOpacity(0.1)),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(height: 16),
          Text(
            value, 
            style: const TextStyle(
              color: Color(0xff1e293b), 
              fontSize: 20, 
              fontWeight: FontWeight.w900,
              letterSpacing: -0.5,
            )
          ),
          const SizedBox(height: 4),
          Text(
            label, 
            style: TextStyle(
              color: const Color(0xff64748b), 
              fontSize: 9, 
              fontWeight: FontWeight.w800, 
              letterSpacing: 1,
            )
          ),
        ],
      ),
    );
  }
}

class CustomSectionTitle extends StatelessWidget {
  final String title;
  const CustomSectionTitle(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 40, bottom: 20),
      child: Row(
        children: [
          Container(
            width: 5, 
            height: 20, 
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xff49a7da), Color(0xff0ea5e9)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xff49a7da).withOpacity(0.3),
                  blurRadius: 10,
                )
              ],
            ),
          ),
          const SizedBox(width: 15),
          Text(
            title, 
            style: const TextStyle(
              color: Color(0xff0f172a), 
              fontSize: 17, 
              fontWeight: FontWeight.w900, 
              letterSpacing: 1.2,
            )
          ),
        ],
      ),
    );
  }
}
