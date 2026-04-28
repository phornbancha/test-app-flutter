import 'package:flutter/material.dart';
import 'home_screen.dart'; // สมมติว่ามีหน้านี้
// import 'login_screen.dart'; // สมมติว่ามีหน้านี้


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // สั่งให้เริ่มเช็กข้อมูลทันทีที่หน้านี้ถูกเปิดขึ้นมา
    _initializeApp();
  }

  Future<void> _initializeApp() async {
    // ⏳ สมมติว่าตรงนี้คือการดึง Token หรือเรียก API (จำลองให้รอ 2 วินาที)
    await Future.delayed(const Duration(seconds: 2));

    // 🛡️ เช็กว่าหน้าจอยังเปิดอยู่ไหม (คล้ายๆ เช็ก isFinishing ใน Android)
    // ป้องกันแอปแครชถ้าผู้ใช้กดปิดแอปไปก่อนที่ API จะโหลดเสร็จ
    if (!mounted) return;

    // 🚀 นำทางไปหน้า Home และ "ทำลาย" หน้า Splash ทิ้ง (เหมือนเรียก finish() แล้ว startActivity())
    // Navigator.pushReplacement(
    //   context,
      MaterialPageRoute(builder: (context) => const HomePage());
    // );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // สีพื้นหลังหน้า Splash
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // โลโก้ของคุณ
            Image.asset(
              'assets/icon_logo_launch.png',
              width: 24,
            ),
            const SizedBox(height: 24), // ระยะห่าง
            // วงกลมหมุนๆ โชว์ว่ากำลังโหลด (เหมือน ProgressBar)
            const CircularProgressIndicator(
              color: Colors.blue, // สีของวงกลมโหลด
            ),
          ],
        ),
      ),
    );
  }
}