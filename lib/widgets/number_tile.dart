import 'package:flutter/material.dart';

class NumberTile extends StatelessWidget {
  final int number;
  final bool isHighlighted;
  final VoidCallback onTap;
  final Color highlightColor;
  final bool isDark;

  const NumberTile({
    super.key,
    required this.number,
    required this.isHighlighted,
    required this.onTap,
    required this.highlightColor,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    final Color bgColor = isHighlighted
        ? highlightColor
        : (isDark ? const Color(0xFF1E1E1E) : Colors.white);

    final double scale = isHighlighted ? 1.05 : 1.0;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedScale(
        scale: scale,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOutBack,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: isHighlighted
                  ? highlightColor
                  : (isDark ? Colors.white12 : Colors.grey.withValues(alpha: 0.3)),
              width: 1.0,
            ),
            boxShadow: isHighlighted
                ? [
                    BoxShadow(
                      color: highlightColor.withValues(alpha: 0.3),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ]
                : [],
          ),
          child: Center(
            child: AnimatedDefaultTextStyle(
              duration: const Duration(milliseconds: 300),
              style: TextStyle(
                fontSize: 16,
                fontWeight: isHighlighted ? FontWeight.bold : FontWeight.w500,
                color: isHighlighted 
                    ? Colors.white 
                    : (isDark ? Colors.white70 : const Color(0xFF212121)),
                fontFamily: 'Montserrat',
              ),
              child: Text('$number'),
            ),
          ),
        ),
      ),
    );
  }
}
