// lib/features/home/controllers/home_controller.dart
import 'package:flutter/material.dart';
import '../models/news_item_data.dart';

class HomeController extends ChangeNotifier {
  // Logic: เก็บสถานะว่าเลือกเมนูอะไรล่าสุด
  String _selectedMenu = 'None';
  String get selectedMenu => _selectedMenu;

  // Logic: ฟังก์ชันจัดการเมื่อกดเมนู
  void updateSelectedMenu(String title) {
    _selectedMenu = title;
    // แจ้งให้ UI ที่ฟังอยู่รู้ว่าข้อมูลเปลี่ยน (เหมือน LiveData.setValue())
    notifyListeners();
  }

  // Logic: สถานะการโหลดข้อมูล
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  // ข้อมูลข่าว (จำลอง — ในอนาคตดึงจาก Repository)
  List<NewsItemData> newsList = [
    const NewsItemData(
      titleName: 'ระบบขัดข้องชั่วคราว',
      description: 'กำลังปรับปรุงเซิร์ฟเวอร์ประจำเดือน',
      urlImage: 'https://picsum.photos/400/200',
    ),
    const NewsItemData(
      titleName: 'อัปเดตฟีเจอร์ใหม่ V2.0',
      description: 'เพิ่มระบบลางานผ่านแอปพลิเคชัน',
      urlImage: 'https://picsum.photos/400/201',
    ),
    const NewsItemData(
      titleName: 'กิจกรรม Townhall',
      description: 'เจอกันวันศุกร์นี้ที่ห้องประชุมใหญ่',
      urlImage: 'https://picsum.photos/400/202',
    ),
  ];

  Future<void> fetchHomeData() async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 2)); // จำลองรอ API

    _isLoading = false;
    notifyListeners();
  }
}
