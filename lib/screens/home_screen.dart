import 'package:flutter/material.dart';
import '../utils/math_utils.dart';
import '../widgets/number_tile.dart';
import '../widgets/math_inspection_sheet.dart';
import '../main.dart'; // To access themeNotifier

enum HighlightRule { odd, even, prime, fibonacci }

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  HighlightRule _selectedRule = HighlightRule.prime; 
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(vsync: this, duration: const Duration(milliseconds: 400));
    _fadeAnimation = CurvedAnimation(parent: _fadeController, curve: Curves.easeIn);
    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  bool _doesMatchRule(int number) {
    switch (_selectedRule) {
      case HighlightRule.odd: return MathUtils.isOdd(number);
      case HighlightRule.even: return MathUtils.isEven(number);
      case HighlightRule.prime: return MathUtils.isPrime(number);
      case HighlightRule.fibonacci: return MathUtils.isFibonacci(number);
    }
  }

  int _getMatchCount() {
    int count = 0;
    for (int i = 1; i <= 100; i++) {
      if (_doesMatchRule(i)) count++;
    }
    return count;
  }

  String _getRuleName(HighlightRule rule) {
    switch (rule) {
      case HighlightRule.odd: return "Odd";
      case HighlightRule.even: return "Even";
      case HighlightRule.prime: return "Primes";
      case HighlightRule.fibonacci: return "Fibonacci";
    }
  }

  String _getSequenceForRule(HighlightRule rule) {
    switch (rule) {
      case HighlightRule.odd: return "1, 3, 5, 7...";
      case HighlightRule.even: return "2, 4, 6, 8...";
      case HighlightRule.prime: return "2, 3, 5, 7...";
      case HighlightRule.fibonacci: return "1, 1, 2, 3...";
    }
  }

  String _getDescriptionForRule(HighlightRule rule) {
    switch (rule) {
      case HighlightRule.odd: return "Numbers not divisible by 2";
      case HighlightRule.even: return "Numbers divisible by 2";
      case HighlightRule.prime: return "Numbers with exactly 2 divisors";
      case HighlightRule.fibonacci: return "Numbers in the Fibonacci sequence";
    }
  }

  Color _getColorForRule(HighlightRule rule) {
    switch (rule) {
      case HighlightRule.odd: return const Color(0xFFFF9800);
      case HighlightRule.even: return const Color(0xFF4CAF50);
      case HighlightRule.prime: return const Color(0xFFB000FF); // Deep purple like screenshot
      case HighlightRule.fibonacci: return const Color(0xFF2196F3);
    }
  }
  
  IconData _getIconForRule(HighlightRule rule) {
    switch (rule) {
      case HighlightRule.odd: return Icons.filter_1;
      case HighlightRule.even: return Icons.filter_2;
      case HighlightRule.prime: return Icons.auto_awesome;
      case HighlightRule.fibonacci: return Icons.blur_on;
    }
  }

  void _onRuleSelected(HighlightRule rule) {
    if (_selectedRule != rule) {
      setState(() => _selectedRule = rule);
      _fadeController.reset();
      _fadeController.forward();
    }
  }

  void _showInspection(BuildContext context, int number) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => MathInspectionSheet(number: number),
    );
  }

  @override
  Widget build(BuildContext context) {
    final int matchCount = _getMatchCount();
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final textColor = isDark ? Colors.white : const Color(0xFF212121);
    final mutedTextColor = isDark ? Colors.white54 : const Color(0xFF757575);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Row (Title + Stats Pill + Theme Toggle)
            Padding(
              padding: const EdgeInsets.only(left: 16, right: 8, top: 16, bottom: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "NumGrid",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w900,
                          color: textColor,
                          fontFamily: 'Montserrat',
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "MATHEMATICAL PATTERNS",
                        style: TextStyle(
                          fontSize: 10,
                          letterSpacing: 1.5,
                          fontWeight: FontWeight.w700,
                          color: mutedTextColor,
                          fontFamily: 'Montserrat',
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      // Stats Pill
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: _getColorForRule(_selectedRule).withValues(alpha: 0.3),
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.bolt, size: 14, color: _getColorForRule(_selectedRule)),
                            const SizedBox(width: 4),
                            Text(
                              "$matchCount/100 Matches",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: textColor,
                                fontFamily: 'Montserrat',
                              ),
                            ),
                          ],
                        ),
                      ),
                      // Theme Toggle
                      IconButton(
                        icon: Icon(
                          isDark ? Icons.light_mode : Icons.dark_mode,
                          color: mutedTextColor,
                          size: 20,
                        ),
                        onPressed: () {
                          themeNotifier.value = isDark ? ThemeMode.light : ThemeMode.dark;
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // Select Highlight Pattern Label
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Text(
                "SELECT HIGHLIGHT PATTERN",
                style: TextStyle(
                  fontSize: 10,
                  letterSpacing: 1.5,
                  fontWeight: FontWeight.w700,
                  color: mutedTextColor,
                  fontFamily: 'Montserrat',
                ),
              ),
            ),
            
            // Pattern Cards (Horizontal Scroll)
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  _buildPatternCard(HighlightRule.odd, isDark),
                  _buildPatternCard(HighlightRule.even, isDark),
                  _buildPatternCard(HighlightRule.prime, isDark),
                  _buildPatternCard(HighlightRule.fibonacci, isDark),
                ],
              ),
            ),
            
            const SizedBox(height: 16),

            // Description Label
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Row(
                children: [
                  Container(
                    width: 4,
                    height: 16,
                    decoration: BoxDecoration(
                      color: _getColorForRule(_selectedRule),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    _getDescriptionForRule(_selectedRule),
                    style: TextStyle(
                      fontSize: 13,
                      fontStyle: FontStyle.italic,
                      fontWeight: FontWeight.w500,
                      color: mutedTextColor,
                      fontFamily: 'Montserrat',
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 8),

            // Grid View
            Expanded(
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: GridView.builder(
                    physics: const BouncingScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 10, // 10 columns as per design
                      crossAxisSpacing: 8,
                      mainAxisSpacing: 8,
                      childAspectRatio: 1.0,
                    ),
                    itemCount: 100,
                    itemBuilder: (context, index) {
                      final number = index + 1;
                      return NumberTile(
                        number: number,
                        isHighlighted: _doesMatchRule(number),
                        onTap: () => _showInspection(context, number),
                        highlightColor: _getColorForRule(_selectedRule),
                        isDark: isDark,
                      );
                    },
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildPatternCard(HighlightRule rule, bool isDark) {
    final bool isSelected = _selectedRule == rule;
    final Color highlightColor = _getColorForRule(rule);
    final String label = _getRuleName(rule);
    final String sequence = _getSequenceForRule(rule);
    
    return GestureDetector(
      onTap: () => _onRuleSelected(rule),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 130, // Fixed width for cards
        height: 90, // Fixed height for cards
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected 
              ? highlightColor 
              : (isDark ? const Color(0xFF1E1E1E) : Colors.white),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected 
                ? highlightColor 
                : (isDark ? Colors.white12 : Colors.grey.withValues(alpha: 0.3)),
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: highlightColor.withValues(alpha: 0.4),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  )
                ]
              : [],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  _getIconForRule(rule),
                  color: isSelected ? Colors.white : (isDark ? Colors.white54 : Colors.black54),
                  size: 20,
                ),
                if (isSelected)
                  const Icon(
                    Icons.check_circle,
                    color: Colors.white,
                    size: 16,
                  ),
              ],
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: isSelected 
                        ? Colors.white 
                        : (isDark ? Colors.white : const Color(0xFF212121)),
                    fontFamily: 'Montserrat',
                  ),
                ),
                Text(
                  sequence,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: isSelected 
                        ? Colors.white70 
                        : (isDark ? Colors.white38 : Colors.black38),
                    fontFamily: 'Montserrat',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
