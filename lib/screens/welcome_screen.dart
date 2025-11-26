import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:animated_text_kit/animated_text_kit.dart';
import 'ludo_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        // Cool gradient background
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF2D1B18), Color(0xFF5D4037), Color(0xFF3E2723)],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Animated Title
              SizedBox(
                height: 80,
                child: DefaultTextStyle(
                  style: const TextStyle(
                    fontSize: 40.0,
                    fontWeight: FontWeight.bold,
                    fontFamily:
                        'Horizon', // Ensure you have a cool font or remove this line
                    color: Colors.white,
                    shadows: [
                      Shadow(
                        blurRadius: 7.0,
                        color: Colors.amber,
                        offset: Offset(0, 0),
                      ),
                    ],
                  ),
                  child: AnimatedTextKit(
                    repeatForever: true,
                    animatedTexts: [
                      FlickerAnimatedText('LUDO STAR'),
                      FlickerAnimatedText('PROJECT 091'),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // Lottie Animation
              SizedBox(
                height: 300,
                width: 300,
                child: Lottie.asset(
                  'assets/dice_roll2.json', // Make sure this file is in your assets folder
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 50),

              // Start Game Button
              ElevatedButton(
                onPressed: () {
                  // Navigate to the main game screen
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const LudoGameScreen(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  foregroundColor: Colors.black87,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 15,
                  ),
                  textStyle: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  elevation: 10,
                  shadowColor: Colors.amberAccent,
                ),
                child: const Text('PLAY NOW'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
