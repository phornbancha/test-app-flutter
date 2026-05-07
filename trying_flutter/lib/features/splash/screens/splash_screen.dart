// lib/features/splash/screens/splash_screen.dart
import 'package:flutter/material.dart';
import '../../home/screens/home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    // ⏳ จำลองการดึง Token หรือเรียก API (ในอนาคตแทนด้วย SharedPreferences)
    await Future.delayed(const Duration(seconds: 2));

    // 🛡️ เช็กว่าหน้าจอยังอยู่ — คล้าย isFinishing() ใน Android
    if (!mounted) return;

    // 🚀 เหมือน startActivity(HomeActivity) + finish()
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const HomePage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: _SplashContent(),
      ),
    );
  }
}

class _SplashContent extends StatelessWidget {
  const _SplashContent();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(
          'assets/icon_logo_launch.png',
          width: 120,
        ),
        const SizedBox(height: 24),
        const CircularProgressIndicator(
          color: Colors.blue,
        ),
      ],
    );
  }
}
