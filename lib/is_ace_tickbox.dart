import 'package:material_ui/material_ui.dart';
import 'package:perudo/perudo_state.dart';
import 'package:provider/provider.dart';

class IsAceTickBox extends StatelessWidget {
  const IsAceTickBox({super.key});

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);
    final perudoState = context.watch<PerudoState>();

    return GestureDetector(
      onTap: perudoState.toggleIsAce,
      child: ConstrainedBox(
        constraints: BoxConstraints(minWidth: double.infinity),
        child: Wrap(
          spacing: 4,
          alignment: .spaceBetween,
          children: [
            Text('Betting in aces?', style: theme.textTheme.titleLarge),
            Checkbox(
              value: perudoState.isAce,
              onChanged: (_) => perudoState.toggleIsAce(),
            ),
          ],
        ),
      ),
    );
  }
}
