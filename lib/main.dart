import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'lib/screens/selector_screen.dart';

void main() {
  // Ensure widgets binding is initialized for system orientation configurations
  WidgetsFlutterBinding.ensureInitialized();
  
  // Set orientation to landscape for the best gaming layout experience
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);

  runApp(const CherokeeBabyGameApp());
}

class CherokeeBabyGameApp extends StatelessWidget {
  const CherokeeBabyGameApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pampers: Cherokee Baby Syllabary',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.purple,
        fontFamily: 'Comic Sans MS', // Kid-friendly fallback font
        useMaterial3: true,
      ),
      home: const SelectorScreen(),
    );
  }
}
