import 'package:flutter/material.dart';
import 'di.dart';
import 'features/home_page.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupDI();
  runApp(const NetworkApp());
}

class NetworkApp extends StatelessWidget {
  const NetworkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Работа с сетью (Dio)',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: const HomePage(),
    );
  }
}
