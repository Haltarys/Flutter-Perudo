import 'package:material_ui/material_ui.dart';

class PerudoState extends ChangeNotifier {
  int totalDiceCount = 20;
  int diceBetCount = 10;
  int knownDiceCount = 5;
  int matchingDiceCount = 5;
  bool isAce = false;

  int updateTotalDiceCount(int value) {
    if (value >= 0) {
      totalDiceCount = value;
      if (diceBetCount > totalDiceCount) {
        diceBetCount = totalDiceCount;
      }
      if (knownDiceCount > totalDiceCount) {
        knownDiceCount = totalDiceCount;
      }
      if (matchingDiceCount > knownDiceCount) {
        matchingDiceCount = knownDiceCount;
      }
    }

    notifyListeners();

    return totalDiceCount;
  }

  int updateDiceBetCount(int value) {
    if (value >= 0) {
      if (value > totalDiceCount) {
        diceBetCount = totalDiceCount;
      } else {
        diceBetCount = value;
      }
    }

    notifyListeners();

    return diceBetCount;
  }

  int updateKnownDiceCount(int value) {
    if (value >= 0) {
      if (value > totalDiceCount) {
        knownDiceCount = totalDiceCount;
      } else {
        knownDiceCount = value;
      }
      if (matchingDiceCount > knownDiceCount) {
        matchingDiceCount = knownDiceCount;
      }
    }

    notifyListeners();

    return knownDiceCount;
  }

  int updateMatchingDiceCount(int value) {
    if (value >= 0) {
      if (value > knownDiceCount) {
        matchingDiceCount = knownDiceCount;
      } else {
        matchingDiceCount = value;
      }
    }

    notifyListeners();

    return matchingDiceCount;
  }

  void toggleIsAce() {
    isAce = !isAce;
    notifyListeners();
  }
}
