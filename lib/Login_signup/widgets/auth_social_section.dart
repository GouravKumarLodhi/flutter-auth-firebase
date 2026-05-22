import 'package:flutter/material.dart';

class AuthSocialSection extends StatelessWidget {
  final String actionText;
  final String linkText;
  final VoidCallback onLinkTap;

  const AuthSocialSection({
    super.key,
    required this.actionText,
    required this.linkText,
    required this.onLinkTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              actionText,
              style: const TextStyle(color: Color(0xFF64748B)),
            ),
            GestureDetector(
              onTap: onLinkTap,
              child: Text(
                linkText,
                style: const TextStyle(
                  color: Color(0xff49a7da),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
