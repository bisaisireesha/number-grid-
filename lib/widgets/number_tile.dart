import 'package:flutter/material.dart';

class NumberTile extends StatelessWidget {
  final int number;
  final bool isHighlighted;
  final VoidCallback onTap;
  final List<Color> highlightColors;

  const NumberTile({
    super.key,
    required this.number,
    required this.isHighlighted,
    required this.onTap,
    required this.highlightColors,
  });

  @override
  Widget build(BuildContext context) {
    // Premium theme gradient colors
    final List<Color> gradientColors = isHighlighted
        ? highlightColors
        : [Colors.white.withValues(alpha: 0.03), Colors.white.withValues(alpha: 0.05)]; // Dim glassmorphism

    final double scale = isHighlighted ? 1.08 : 0.96;
    final double opacity = isHighlighted ? 1.0 : 0.45;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedScale(
        scale: scale,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutBack,
        child: AnimatedOpacity(
          opacity: opacity,
          duration: const Duration(milliseconds: 300),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: gradientColors,
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isHighlighted
                    ? highlightColors[1].withValues(alpha: 0.5)
                    : Colors.white.withValues(alpha: 0.08),
                width: isHighlighted ? 1.8 : 1.0,
              ),
              boxShadow: isHighlighted
                  ? [
                      BoxShadow(
                        color: highlightColors[0].withValues(alpha: 0.4),
                        blurRadius: 12,
                        spreadRadius: 1,
                        offset: const Offset(0, 4),
                      ),
                    ]
                  : [],
            ),
            child: Center(
              child: AnimatedDefaultTextStyle(
                duration: const Duration(milliseconds: 250),
                style: TextStyle(
                  fontSize: isHighlighted ? 19 : 16,
                  fontWeight: isHighlighted ? FontWeight.bold : FontWeight.w500,
                  color: isHighlighted ? Colors.white : Colors.white.withValues(alpha: 0.85),
                  fontFamily: 'Montserrat', // Modern typography
                  shadows: isHighlighted
                      ? [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.3),
                            blurRadius: 4,
                            offset: const Offset(0, 1),
                          ),
                        ]
                      : [],
                ),
                child: Text('$number'),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
