import 'package:flutter/material.dart';

class HomeController extends ChangeNotifier {
  // Logic: เก็บสถานะว่าเลือกเมนูอะไรล่าสุด
  String _selectedMenu = "None";
  String get selectedMenu => _selectedMenu;

  // Logic: ฟังก์ชันจัดการเมื่อกดเมนู
  void updateSelectedMenu(String title) {
    _selectedMenu = title;
    
    // สำคัญมาก: แจ้งให้ UI ที่ฟังอยู่รู้ว่าข้อมูลเปลี่ยนแล้วนะ (เหมือนการ Re-render)
    notifyListeners(); 
  }

  // Logic: จำลองการโหลดข้อมูลจาก API
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  Future<void> fetchHomeData() async {
    _isLoading = true;
    notifyListeners();

    await Future.delayed(const Duration(seconds: 2)); // จำลองรอ API

    _isLoading = false;
    notifyListeners();
  }
}