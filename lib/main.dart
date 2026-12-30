import 'package:material_ui/material_ui.dart';
import 'package:perudo/home.dart';
import 'package:perudo/perudo_state.dart';
import 'package:perudo/theme.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => PerudoState(),
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: theme,
        home: const Home(title: 'Perudo probability calculator'),
      ),
    );
  }
}
