import 'package:material_ui/material_ui.dart';
import 'package:perudo/perudo_form.dart';

class Home extends StatelessWidget {
  final String title;

  const Home({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Row(mainAxisAlignment: .center, children: [Text(title)]),
      ),
      body: Padding(padding: const EdgeInsets.all(8.0), child: PerudoForm()),
    );
  }
}
