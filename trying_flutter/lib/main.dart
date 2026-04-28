import 'package:flutter/material.dart';
import 'screens/splash_screen.dart'; // อิมพอร์ตหน้าที่สร้างไว้

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
@override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Awesome App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const SplashScreen(), // โยนหน้าที่ไปให้ SplashScreen จัดการ
    );
  }
}

