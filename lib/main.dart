import 'package:flutter/material.dart';
import 'package:questoes_enem/routes/delegate/delegate.dart';
import 'package:questoes_enem/services/setup_locator.dart';

void main() {
  setupLocator();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      title: 'Visual Física - Questões ENEM',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF145DA0),
          primary: const Color(0xFF145DA0),
          secondary: const Color(0xFFFF7A00),
        ),
        useMaterial3: true,
      ),
      routerConfig: MyGoRouterDelegate.router,
    );
  }
}
