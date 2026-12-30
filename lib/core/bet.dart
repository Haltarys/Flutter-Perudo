import 'dart:math';

class Bet {
  final int totalDiceCount;
  final int diceBetCount;
  final int knownDiceCount;
  final int matchingDiceCount;

  late final int n;
  late final int k;

  // 1/6 chance to roll an ace
  static const double aceP = 1 / 6;

  // 1/3 = 1/6 chance for regular numbers + ace probability
  static const double regularP = 1 / 3;

  Bet({
    required this.totalDiceCount,
    required this.diceBetCount,
    required this.knownDiceCount,
    required this.matchingDiceCount,
  }) {
    n = totalDiceCount - knownDiceCount;
    k = diceBetCount - matchingDiceCount;

    assertCorrectness();
  }

  void assertCorrectness() {
    if (totalDiceCount < 0) {
      throw ArgumentError('totalDiceCount must be greater than or equal to 0');
    }

    if (diceBetCount < 0) {
      throw ArgumentError('diceBetCount must be greater than or equal to 0');
    }

    if (knownDiceCount < 0) {
      throw ArgumentError('knownDiceCount must be greater than or equal to 0');
    }

    if (matchingDiceCount < 0) {
      throw ArgumentError(
        'matchingDiceCount must be greater than or equal to 0',
      );
    }

    if (diceBetCount > totalDiceCount) {
      throw ArgumentError(
        'diceBetCount must be less than or equal to totalDiceCount',
      );
    }

    if (knownDiceCount > totalDiceCount) {
      throw ArgumentError(
        'knownDiceCount must be less than or equal to totalDiceCount',
      );
    }

    if (matchingDiceCount > knownDiceCount) {
      throw ArgumentError(
        'matchingDiceCount must be less than or equal to knownDiceCount',
      );
    }
  }

  // BigInt to avoid overflow with large factorials
  BigInt factorial(int n) {
    BigInt res = BigInt.from(1);

    for (int i = 2; i <= n; i++) {
      res *= BigInt.from(i);
    }

    return res;
  }

  int comb(int n, int k) {
    return (factorial(n) / (factorial(k) * factorial(n - k))).toInt();
  }

  double computeBinomialLaw(int n, int k, double p) {
    return (comb(n, k) * pow(p, k) * pow(1 - p, n - k)).toDouble();
  }

  // Computes the complementary cumulative distribution function (CDF) for a binomial distribution.
  double computeComplementaryCDF(int n, int k, double p) {
    double res = 0;

    for (int i = k; i <= n; i++) {
      res += computeBinomialLaw(n, i, p);
    }

    return res;
  }

  double get successProbability {
    return computeComplementaryCDF(n, k, regularP);
  }

  double get exactCountProbability {
    return computeBinomialLaw(n, k, regularP);
  }

  double get aceSuccessProbability {
    return computeComplementaryCDF(n, k, aceP);
  }

  double get aceExactCountProbability {
    return computeBinomialLaw(n, k, aceP);
  }
}
