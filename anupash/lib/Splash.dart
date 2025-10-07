import 'package:flutter/material.dart';
import 'dart:async'; // For Timer
import 'welcome_screen.dart'; // Import WelcomeScreen

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  // Navigate to WelcomeScreen after 2 seconds
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 2), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const WelcomeScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand, // Fill the screen with background
        children: [Opacity(opacity:0.7,
        child:Image.asset(
            'assets/images/Cow_splash.jpg',
            fit: BoxFit.cover,
          ),),
          // 🔹 Foreground logo and title
          Center(
            child: Padding(
              padding: const EdgeInsets.only(top:100),
              child: Column(
                children: [
                  // 🐮 App Logo inside white circular avatar
                  CircleAvatar(
                    radius: 70,
                    backgroundColor: Colors.white,

                    child:Image.asset(
                      'assets/logo/Anupash_Logoo.png',
                      width: 100,
                      height: 100,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // 📝 App Name
                  const Text(
                    'ANUPASH',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 2,
                    ),
                  ),

                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
