import 'dart:ui';
import 'package:flutter/material.dart';

/// A custom bottom navigation bar with entrance animations and a glassmorphism effect.
///
/// Features include:
/// * Slide and fade entrance animations.
/// * Glassmorphism (blur) background.
/// * Animated selection indicator.
/// * Haptic-like scaling on icons.
class CustomBottomNavBar extends StatefulWidget {
  /// The index of the currently selected tab.
  final int selectedIndex;

  /// Callback function triggered when a navigation item is tapped.
  final Function(int) onItemSelected;

  /// Creates a [CustomBottomNavBar].
  const CustomBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  @override
  State<CustomBottomNavBar> createState() => _CustomBottomNavBarState();
}

class _CustomBottomNavBarState extends State<CustomBottomNavBar> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutQuart,
    ));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeIn,
    ));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    double width = size.width - 32;
    double itemWidth = width / 5;
    const activeColor = Color(0xff49a7da);

    return SlideTransition(
      position: _slideAnimation,
      child: FadeTransition(
        opacity: _fadeAnimation,
        child: Container(
          height: 85,
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 25),
          child: Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(35),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.85),
                      borderRadius: BorderRadius.circular(35),
                      border: Border.all(
                        color: Colors.black.withOpacity(0.05),
                        width: 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.08),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Stack(
                      children: [
                        AnimatedPositioned(
                          duration: const Duration(milliseconds: 500),
                          curve: Curves.elasticOut,
                          left: (widget.selectedIndex * itemWidth) + (itemWidth / 2) - 25,
                          top: 10,
                          child: Container(
                            width: 50,
                            height: 50,
                            decoration: BoxDecoration(
                              color: activeColor.withOpacity(0.1),
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: activeColor.withOpacity(0.2),
                                  blurRadius: 15,
                                  spreadRadius: 1,
                                ),
                              ],
                              gradient: RadialGradient(
                                colors: [
                                  activeColor.withOpacity(0.15),
                                  activeColor.withOpacity(0.0),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Row(
                          children: [
                            _buildNavItem(0, Icons.home_rounded, "Home"),
                            _buildNavItem(1, Icons.auto_graph_rounded, "Blogs"),
                            _buildNavItem(2, Icons.workspace_premium_rounded, "Algo"),
                            _buildNavItem(3, Icons.layers_rounded, "Service"),
                            _buildNavItem(4, Icons.person_rounded, "About"),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Builds an individual navigation item.
  ///
  /// [index] - The position of the item in the bar.
  /// [icon] - The icon to display.
  /// [label] - The text label to display below the icon.
  Widget _buildNavItem(int index, IconData icon, String label) {
    bool isSelected = widget.selectedIndex == index;
    const activeColor = Color(0xff49a7da);
    const inactiveColor = Color(0xff94a3b8);

    return Expanded(
      child: GestureDetector(
        onTap: () => widget.onItemSelected(index),
        behavior: HitTestBehavior.opaque,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedScale(
              duration: const Duration(milliseconds: 500),
              scale: isSelected ? 1.15 : 1.0,
              curve: Curves.elasticOut,
              child: Icon(
                icon,
                color: isSelected ? activeColor : inactiveColor,
                size: 26,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isSelected ? activeColor : inactiveColor,
                fontSize: 10,
                fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              height: 4,
              width: isSelected ? 4 : 0,
              decoration: BoxDecoration(
                color: activeColor,
                shape: BoxShape.circle,
                boxShadow: isSelected ? [
                  BoxShadow(
                    color: activeColor.withOpacity(0.5),
                    blurRadius: 6,
                    spreadRadius: 1,
                  )
                ] : [],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
