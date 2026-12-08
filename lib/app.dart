import 'package:material_ui/material_ui.dart';
import 'package:hello/pages/number_generator.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: NumberGeneratorPage(),
    );
  }
}
