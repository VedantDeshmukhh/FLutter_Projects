
import 'package:flutter/material.dart';
import 'package:hairrr/Homepage.dart';
import 'package:hairrr/booking.dart';
import 'package:hairrr/login.dart';
import 'paymenr.dart';
import 'profile.dart';
import 'signup.dart';
import 'slot.dart';
import 'splash.dart';

void main() {
  runApp(const BarberApp());
}

class BarberApp extends StatelessWidget {
  const BarberApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Barber Shop Booking',
      theme: ThemeData(
        primarySwatch: Colors.brown,
        scaffoldBackgroundColor: const Color(0xFFF5EDE3),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF2F2E2E),
          foregroundColor: Colors.white,
        ),
      ),
      initialRoute: '/splash',
      routes: {
        '/splash': (context) => const SplashPage(),
        '/login': (context) => const LoginPage(),
        '/signup': (context) => const SignupPage(),
        '/home': (context) => const HomePage(),
        '/slot': (context) => const ChooseSlotPage(),
        '/payment': (context) => const PaymentPage(),
        '/booking': (context) => const BookingPage(),
        '/profile': (context) => const ProfilePage(),
      },
    );
  }
}
