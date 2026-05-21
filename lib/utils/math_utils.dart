import 'dart:math';

class MathUtils {
  // Precomputed Fibonacci numbers in the range [1, 100]
  static const Set<int> _fibonacciNumbers = {1, 2, 3, 5, 8, 13, 21, 34, 55, 89};

  // Precomputed Primes up to 100 for fast indexing
  static const List<int> _primesUpTo100 = [
    2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37, 41, 43, 47, 53, 59, 61, 67, 71, 73, 79, 83, 89, 97
  ];

  // Precomputed Fibonacci indexes for elements in range [1, 100]
  // In standard Fibonacci: F_1 = 1, F_2 = 1, F_3 = 2, F_4 = 3, F_5 = 5, F_6 = 8, F_7 = 13, F_8 = 21, F_9 = 34, F_10 = 55, F_11 = 89
  static const Map<int, String> _fibonacciIndices = {
    1: '1st & 2nd',
    2: '3rd',
    3: '4th',
    5: '5th',
    8: '6th',
    13: '7th',
    21: '8th',
    34: '9th',
    55: '10th',
    89: '11th',
  };

  /// Determines if a number is odd
  static bool isOdd(int n) => n % 2 != 0;

  /// Determines if a number is even
  static bool isEven(int n) => n % 2 == 0;

  /// Determines if a number is prime using the optimized 6k +/- 1 method
  static bool isPrime(int n) {
    if (n <= 1) return false;
    if (n <= 3) return true;
    if (n % 2 == 0 || n % 3 == 0) return false;
    
    // Check divisors up to sqrt(n)
    int limit = sqrt(n).toInt();
    for (int i = 5; i <= limit; i += 6) {
      if (n % i == 0 || n % (i + 2) == 0) return false;
    }
    return true;
  }

  /// Determines if a number is a Fibonacci number in range [1, 100]
  static bool isFibonacci(int n) {
    return _fibonacciNumbers.contains(n);
  }

  /// Finds all divisors of a number n
  static List<int> getDivisors(int n) {
    List<int> divisors = [];
    for (int i = 1; i <= n; i++) {
      if (n % i == 0) {
        divisors.add(i);
      }
    }
    return divisors;
  }

  /// Finds the prime factorization of a number
  static List<int> getPrimeFactors(int n) {
    if (n <= 1) return [];
    List<int> factors = [];
    int temp = n;
    
    // Extract factors of 2
    while (temp % 2 == 0) {
      factors.add(2);
      temp = temp ~/ 2;
    }
    
    // Extract odd factors
    for (int i = 3; i * i <= temp; i += 2) {
      while (temp % i == 0) {
        factors.add(i);
        temp = temp ~/ i;
      }
    }
    
    // Remaining prime
    if (temp > 1) {
      factors.add(temp);
    }
    
    return factors;
  }

  /// Formats the prime factorization as a string like "2² × 3"
  static String formatPrimeFactorization(int n) {
    if (n <= 1) return "No prime factors";
    List<int> factors = getPrimeFactors(n);
    Map<int, int> counts = {};
    for (var f in factors) {
      counts[f] = (counts[f] ?? 0) + 1;
    }
    
    List<String> parts = [];
    // Sort prime factors
    var sortedKeys = counts.keys.toList()..sort();
    for (var key in sortedKeys) {
      int power = counts[key]!;
      if (power == 1) {
        parts.add("$key");
      } else {
        parts.add("$key${_toSuperscript(power)}");
      }
    }
    return parts.join(" × ");
  }

  /// Helper to convert integer to superscript string
  static String _toSuperscript(int num) {
    const superscripts = {
      '0': '⁰', '1': '¹', '2': '²', '3': '³', '4': '⁴',
      '5': '⁵', '6': '⁶', '7': '⁷', '8': '⁸', '9': '⁹'
    };
    return num.toString().split('').map((char) => superscripts[char] ?? char).join();
  }

  /// Returns prime index for primes <= 100
  static String getPrimeOrdinal(int n) {
    int idx = _primesUpTo100.indexOf(n);
    if (idx == -1) return "";
    int ordinal = idx + 1;
    if (ordinal == 1) return "1st";
    if (ordinal == 2) return "2nd";
    if (ordinal == 3) return "3rd";
    return "${ordinal}th";
  }

  /// Generates a premium and mathematically educational fact about the number
  static String getNumberTrivia(int n) {
    if (n == 1) {
      return "1 is the multiplicative identity. It is neither prime nor composite, but it is the starting term of both the Fibonacci sequence and positive integers.";
    }

    List<String> facts = [];

    // Check Fibonacci
    if (isFibonacci(n)) {
      facts.add("It is a Fibonacci number, representing the ${_fibonacciIndices[n]!} term in the sequence.");
    }

    // Check Prime
    if (isPrime(n)) {
      facts.add("It is the ${getPrimeOrdinal(n)} prime number, meaning it has exactly two distinct divisors: 1 and itself.");
      
      // Sophie Germain prime check: 2p + 1 is also prime
      if (isPrime(2 * n + 1)) {
        facts.add("It is a Sophie Germain prime because ${2 * n + 1} (2p + 1) is also prime.");
      }
      // Twin prime check
      if (isPrime(n - 2) || isPrime(n + 2)) {
        facts.add("It is part of a Twin Prime pair.");
      }
    } else {
      // Perfect square check
      double root = sqrt(n);
      if (root == root.toInt()) {
        facts.add("It is a perfect square ($n = ${root.toInt()}²).");
      }
      
      // Perfect number check
      int sumOfProperDivisors = getDivisors(n).where((d) => d < n).fold(0, (a, b) => a + b);
      if (sumOfProperDivisors == n) {
        facts.add("It is a rare Perfect Number, equal to the sum of its proper divisors (${getDivisors(n).where((d) => d < n).join(' + ')} = $n).");
      }
    }

    // Harshad number check (divisible by sum of its digits)
    int digitSum = n.toString().split('').map(int.parse).fold(0, (a, b) => a + b);
    if (n % digitSum == 0) {
      facts.add("It is a Harshad number in base 10 because it is divisible by the sum of its digits ($digitSum).");
    }

    if (facts.isEmpty) {
      if (isEven(n)) {
        return "$n is an even composite number. Its divisors are ${getDivisors(n).join(', ')}, and its prime factorization is ${formatPrimeFactorization(n)}.";
      } else {
        return "$n is an odd composite number. Its divisors are ${getDivisors(n).join(', ')}, and its prime factorization is ${formatPrimeFactorization(n)}.";
      }
    }

    return "$n ${isEven(n) ? 'is an even' : 'is an odd'} number. ${facts.join(' ')}";
  }
}
