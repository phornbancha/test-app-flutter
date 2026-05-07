import 'package:flutter/material.dart';
import 'features/splash/screens/splash_screen.dart';
import 'package:provider/provider.dart';
import 'features/home/controllers/home_controller.dart';

void main() {
  runApp(MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => HomeController()),
      ],
      child: const MyApp(),
    ),);
  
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

