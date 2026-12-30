import 'package:material_ui/material_ui.dart';
import 'package:perudo/betting_odds.dart';
import 'package:perudo/is_ace_tickbox.dart';
import 'package:perudo/parameter_field.dart';
import 'package:perudo/perudo_state.dart';
import 'package:provider/provider.dart';

class PerudoForm extends StatelessWidget {
  const PerudoForm({super.key});

  @override
  Widget build(BuildContext context) {
    final perudoState = context.watch<PerudoState>();

    return SafeArea(
      child: Column(
        spacing: 8,
        mainAxisAlignment: .spaceBetween,
        children: [
          BettingOdds(),

          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                return SingleChildScrollView(
                  padding: const EdgeInsets.only(bottom: 16.0),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight - 16.0,
                    ),
                    child: Column(
                      spacing: 8,
                      mainAxisAlignment: .end,
                      children: [
                        ParameterField(
                          label: 'Total dice count',
                          initialValue: perudoState.totalDiceCount,
                          updateDiceCount: perudoState.updateTotalDiceCount,
                        ),
                        ParameterField(
                          label: 'Dice bet count',
                          initialValue: perudoState.diceBetCount,
                          updateDiceCount: perudoState.updateDiceBetCount,
                        ),
                        ParameterField(
                          label: 'Known dice count',
                          initialValue: perudoState.knownDiceCount,
                          updateDiceCount: perudoState.updateKnownDiceCount,
                        ),
                        ParameterField(
                          label: 'Matching dice count',
                          initialValue: perudoState.matchingDiceCount,
                          updateDiceCount: perudoState.updateMatchingDiceCount,
                        ),
                        IsAceTickBox(),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
