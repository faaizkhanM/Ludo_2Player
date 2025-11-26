import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/ludo_provider.dart';
import 'screens/welcome_screen.dart'; // Import the new screen

void main() {
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => LudoProvider())],
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Ludo Pro',
        // Change home to WelcomeScreen
        home: WelcomeScreen(),
      ),
    ),
  );
}
