import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class ParameterField extends StatefulWidget {
  final String label;
  final int initialValue;
  final int Function(int) updateDiceCount;

  const ParameterField({
    super.key,
    required this.label,
    required this.initialValue,
    required this.updateDiceCount,
  });

  @override
  State<ParameterField> createState() => _ParameterFieldState();
}

class _ParameterFieldState extends State<ParameterField> {
  late final TextEditingController controller;
  late final FocusNode focusNode;

  @override
  void initState() {
    controller = TextEditingController(text: widget.initialValue.toString());
    focusNode = FocusNode()..addListener(handleFocusChange);
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final String text = widget.initialValue.toString();

      if (mounted && controller.text != text) {
        controller.text = text;
      }
    });

    return ConstrainedBox(
      constraints: BoxConstraints(minWidth: double.infinity),
      child: Wrap(
        alignment: .spaceBetween,
        crossAxisAlignment: .center,
        spacing: 4,
        children: [
          Text('${widget.label}:', style: theme.textTheme.titleLarge),
          Row(
            spacing: 4,
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                icon: Icon(Icons.remove),
                tooltip: "Decrement",
                color: theme.colorScheme.primary,
                style: IconButton.styleFrom(
                  foregroundColor: theme.colorScheme.onPrimary,
                  backgroundColor: theme.colorScheme.primary,
                ),
                onPressed: decrement,
              ),

              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 64),
                child: TextField(
                  controller: controller,
                  focusNode: focusNode,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(16)),
                    ),
                  ),
                  textAlign: TextAlign.center,
                  keyboardType: TextInputType.number,
                  inputFormatters: <TextInputFormatter>[
                    FilteringTextInputFormatter.digitsOnly,
                  ],
                  onChanged: setManualValue,
                ),
              ),

              IconButton(
                icon: Icon(Icons.add),
                color: theme.colorScheme.primary,
                tooltip: "Increment",
                style: IconButton.styleFrom(
                  foregroundColor: theme.colorScheme.onPrimary,
                  backgroundColor: theme.colorScheme.primary,
                ),
                onPressed: increment,
              ),
            ],
          ),
        ],
      ),
    );
  }

  void handleFocusChange() {
    if (!focusNode.hasFocus) {
      if (controller.text.isEmpty) {
        controller.text = '0';
        widget.updateDiceCount(0);
      } else {
        final int diceCount = int.parse(controller.text);
        controller.text = widget.updateDiceCount(diceCount).toString();
      }
    }
  }

  void decrement() {
    if (widget.initialValue > 0) {
      final int diceCount = widget.updateDiceCount(widget.initialValue - 1);
      controller.text = diceCount.toString();
    }
  }

  void increment() {
    final int diceCount = widget.updateDiceCount(widget.initialValue + 1);
    controller.text = diceCount.toString();
  }

  void setManualValue(String value) {
    if (value.isEmpty) {
      controller.text = '0';
      widget.updateDiceCount(0);
    } else {
      final int diceCount = int.parse(value);
      widget.updateDiceCount(diceCount);
    }
  }
}
