import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';

import 'di/service_locator.dart';
import 'screens/logo_search_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  
  setupServiceLocator();
  
  runApp(const LogoApp());
}

class LogoApp extends StatelessWidget {
  const LogoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Поиск логотипов',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          elevation: 2,
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: const LogoSearchScreen(),
    );
  }
}