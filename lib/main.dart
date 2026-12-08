import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'screens/destination_list_screen.dart';
import 'theme/alterra_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  SystemChrome.setSystemUIOverlayStyle(AlterraTheme.systemOverlayStyle);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Alterra',
      debugShowCheckedModeBanner: false,
      theme: AlterraTheme.build(),
      home: const DestinationListScreen(),
    );
  }
}
