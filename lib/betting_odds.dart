import 'package:material_ui/material_ui.dart';
import 'package:perudo/core/bet.dart';
import 'package:perudo/perudo_state.dart';
import 'package:provider/provider.dart';

class BettingOdds extends StatelessWidget {
  const BettingOdds({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final perudoState = context.watch<PerudoState>();
    final Bet bet = Bet(
      diceBetCount: perudoState.diceBetCount,
      totalDiceCount: perudoState.totalDiceCount,
      knownDiceCount: perudoState.knownDiceCount,
      matchingDiceCount: perudoState.matchingDiceCount,
    );

    return SizedBox(
      width: double.infinity,
      child: Column(
        spacing: 4,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: Text(
              'Betting odds',
              style: theme.textTheme.headlineLarge,
              textAlign: .center,
            ),
          ),
          ConstrainedBox(
            constraints: BoxConstraints(minWidth: double.infinity),
            child: Wrap(
              alignment: .spaceBetween,
              crossAxisAlignment: .center,
              children: [
                Row(
                  mainAxisSize: .min,
                  children: [
                    Text('Probability of ', style: theme.textTheme.titleMedium),
                    Text(
                      '${perudoState.diceBetCount} or more',
                      style: theme.textTheme.titleMedium!.copyWith(
                        fontWeight: .bold,
                      ),
                    ),
                    Text(' dice: ', style: theme.textTheme.titleMedium),
                  ],
                ),
                ColouredOdds(
                  odds: perudoState.isAce
                      ? bet.aceSuccessProbability
                      : bet.successProbability,
                ),
              ],
            ),
          ),
          ConstrainedBox(
            constraints: BoxConstraints(minWidth: double.infinity),
            child: Wrap(
              alignment: .spaceBetween,
              crossAxisAlignment: .center,
              children: [
                Row(
                  mainAxisSize: .min,
                  children: [
                    Text('Probability of ', style: theme.textTheme.titleMedium),
                    Text(
                      'exactly ${perudoState.diceBetCount}',
                      style: theme.textTheme.titleMedium!.copyWith(
                        fontWeight: .bold,
                      ),
                    ),
                    Text(' dice: ', style: theme.textTheme.titleMedium),
                  ],
                ),
                ColouredOdds(
                  odds: perudoState.isAce
                      ? bet.aceExactCountProbability
                      : bet.exactCountProbability,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ColouredOdds extends StatelessWidget {
  const ColouredOdds({super.key, required this.odds});

  final double odds;

  @override
  Widget build(BuildContext context) {
    final scoreColor = TweenSequence<Color?>([
      TweenSequenceItem(
        tween: ColorTween(begin: Colors.red[900], end: Colors.red),
        weight: 45,
      ),
      TweenSequenceItem(
        tween: ColorTween(begin: Colors.red, end: Colors.orange),
        weight: 10,
      ),
      TweenSequenceItem(
        tween: ConstantTween<Color?>(Colors.orange),
        weight: 10,
      ),
      TweenSequenceItem(
        tween: ColorTween(begin: Colors.orange, end: Colors.green),
        weight: 10,
      ),
      TweenSequenceItem(
        tween: ColorTween(begin: Colors.green, end: Colors.green[900]),
        weight: 25,
      ),
    ]);

    // Clamping to avoid precision bugs when calling scoreColor.transform()
    final fixedOdds = odds.clamp(0.0, 1.0);

    return Text(
      '${(fixedOdds * 100).toStringAsFixed(2)}%',
      style: Theme.of(context).textTheme.headlineMedium!
          .copyWith(color: scoreColor.transform(fixedOdds), fontWeight: .bold),
    );
  }
}
