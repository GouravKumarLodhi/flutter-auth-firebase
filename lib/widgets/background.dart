import 'package:flutter/material.dart';

class AppBackground extends StatelessWidget {
  final Widget child;
  final Color? color;

  const AppBackground({super.key, required this.child, this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: color ?? Colors.white,
      child: child,
    );
  }
}
