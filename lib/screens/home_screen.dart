import 'package:flutter/material.dart';
import '../utils/math_utils.dart';
import '../widgets/number_tile.dart';
import '../widgets/math_inspection_sheet.dart';

enum HighlightRule {
  odd,
  even,
  prime,
  fibonacci,
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  HighlightRule _selectedRule = HighlightRule.prime; // default selection
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeIn,
    );
    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  // Check if a number matches the current active rule
  bool _doesMatchRule(int number) {
    switch (_selectedRule) {
      case HighlightRule.odd:
        return MathUtils.isOdd(number);
      case HighlightRule.even:
        return MathUtils.isEven(number);
      case HighlightRule.prime:
        return MathUtils.isPrime(number);
      case HighlightRule.fibonacci:
        return MathUtils.isFibonacci(number);
    }
  }

  // Count matches in range 1-100
  int _getMatchCount() {
    int count = 0;
    for (int i = 1; i <= 100; i++) {
      if (_doesMatchRule(i)) count++;
    }
    return count;
  }

  // Get description for the active rule
  String _getRuleDescription() {
    switch (_selectedRule) {
      case HighlightRule.odd:
        return "Numbers not divisible by 2";
      case HighlightRule.even:
        return "Numbers divisible by 2";
      case HighlightRule.prime:
        return "Numbers with exactly 2 divisors";
      case HighlightRule.fibonacci:
        return "Terms in the Fibonacci sequence";
    }
  }

  // Get gradient colors for the active rule
  List<Color> _getColorsForRule(HighlightRule rule) {
    switch (rule) {
      case HighlightRule.odd:
        return const [Color(0xFF00E5FF), Color(0xFF007BFF)]; // Cyan to Blue
      case HighlightRule.even:
        return const [Color(0xFFFFDF00), Color(0xFFFF8C00)]; // Gold to Orange
      case HighlightRule.prime:
        return const [Color(0xFF7F00FF), Color(0xFFE100FF)]; // Violet to Magenta
      case HighlightRule.fibonacci:
        return const [Color(0xFF00FF87), Color(0xFF00B359)]; // Neon Green to Emerald
    }
  }

  void _onRuleSelected(HighlightRule rule) {
    if (_selectedRule != rule) {
      setState(() {
        _selectedRule = rule;
      });
      // Trigger a subtle screen entrance/refresh animation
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

    return Scaffold(
      backgroundColor: const Color(0xFF07040F), // Ultra dark space background
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // App Header Section
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "NumGrid",
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                          color: Colors.white,
                          letterSpacing: -0.5,
                          fontFamily: 'Montserrat',
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        "MATHEMATICAL PATTERNS",
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                          color: Colors.white.withValues(alpha: 0.4),
                          letterSpacing: 2.0,
                        ),
                      ),
                    ],
                  ),
                  // Dashboard Stats Bubble
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFF7F00FF).withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: const Color(0xFF7F00FF).withValues(alpha: 0.3),
                      ),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.flash_on, size: 14, color: Color(0xFFE100FF)),
                        const SizedBox(width: 4),
                        Text(
                          "$matchCount/100 Matches",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Pattern Rule Selector Row
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              child: Text(
                "SELECT HIGHLIGHT PATTERN",
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  color: Colors.white24,
                  letterSpacing: 1.5,
                ),
              ),
            ),
            
            SizedBox(
              height: 114,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 18),
                physics: const BouncingScrollPhysics(),
                children: [
                  _buildRuleCard(
                    rule: HighlightRule.odd,
                    title: "Odd",
                    subtitle: "1, 3, 5, 7...",
                    icon: Icons.looks_one_outlined,
                  ),
                  _buildRuleCard(
                    rule: HighlightRule.even,
                    title: "Even",
                    subtitle: "2, 4, 6, 8...",
                    icon: Icons.looks_two_outlined,
                  ),
                  _buildRuleCard(
                    rule: HighlightRule.prime,
                    title: "Primes",
                    subtitle: "2, 3, 5, 7...",
                    icon: Icons.auto_awesome_outlined,
                  ),
                  _buildRuleCard(
                    rule: HighlightRule.fibonacci,
                    title: "Fibonacci",
                    subtitle: "1, 1, 2, 3...",
                    icon: Icons.grain_outlined,
                  ),
                ],
              ),
            ),

            // Active Rule Description Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              child: Row(
                children: [
                  Container(
                    width: 6,
                    height: 18,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: _getColorsForRule(_selectedRule),
                      ),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    _getRuleDescription(),
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: Colors.white.withValues(alpha: 0.55),
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),

            // 10x10 Grid View Area
            Expanded(
              child: FadeTransition(
                opacity: _fadeAnimation,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.015),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.04),
                        width: 1.5,
                      ),
                    ),
                    child: GridView.builder(
                      physics: const BouncingScrollPhysics(),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 10,
                        crossAxisSpacing: 6,
                        mainAxisSpacing: 6,
                        childAspectRatio: 1.0, // Perfect squares
                      ),
                      itemCount: 100,
                      itemBuilder: (context, index) {
                        final number = index + 1;
                        final isHighlighted = _doesMatchRule(number);
                        return NumberTile(
                          number: number,
                          isHighlighted: isHighlighted,
                          onTap: () => _showInspection(context, number),
                          highlightColors: _getColorsForRule(_selectedRule),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRuleCard({
    required HighlightRule rule,
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    final bool isSelected = _selectedRule == rule;
    final List<Color> colors = _getColorsForRule(rule);
    
    return GestureDetector(
      onTap: () => _onRuleSelected(rule),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 136,
        margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          gradient: isSelected
              ? LinearGradient(
                  colors: colors,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : LinearGradient(
                  colors: [Colors.white.withValues(alpha: 0.03), Colors.white.withValues(alpha: 0.05)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? colors[1].withValues(alpha: 0.6)
                : Colors.white.withValues(alpha: 0.06),
            width: isSelected ? 1.5 : 1.0,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: colors[0].withValues(alpha: 0.3),
                    blurRadius: 10,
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
              children: [
                Icon(
                  icon,
                  size: 20,
                  color: isSelected ? Colors.white : Colors.white.withValues(alpha: 0.4),
                ),
                if (isSelected)
                  const Icon(
                    Icons.check_circle,
                    size: 14,
                    color: Colors.white,
                  ),
              ],
            ),
            const SizedBox(height: 4),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: isSelected ? Colors.white : Colors.white.withValues(alpha: 0.8),
                    fontFamily: 'Montserrat',
                  ),
                ),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w400,
                    color: isSelected ? Colors.white.withValues(alpha: 0.7) : Colors.white.withValues(alpha: 0.35),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
