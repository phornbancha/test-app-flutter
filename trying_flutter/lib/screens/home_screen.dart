import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/home_controller.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // ดึง Controller มาใช้งาน
    final homeController = context.watch<HomeController>();

    return Scaffold(
      appBar: AppBar(title: const Text('Home Page')),
      body: homeController.isLoading 
        ? const Center(child: CircularProgressIndicator()) // ถ้าโหลดอยู่โชว์วงกลม
        : SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Text('Selected: ${homeController.selectedMenu}', 
                     style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                
                const SizedBox(height: 20),

                GridView.count(
                  shrinkWrap: true,
                  crossAxisCount: 2,
                  children: [
                    _buildMenuCard(context, Icons.article, 'Articles', Colors.blue),
                    _buildMenuCard(context, Icons.settings, 'Settings', Colors.orange),
                  ],
                ),
              ],
            ),
          ),
    );
  }

  Widget _buildMenuCard(BuildContext context, IconData icon, String title, Color color) {
    return InkWell(
      onTap: () {
        // การเรียกใช้ Logic: สั่งให้ Controller อัปเดตข้อมูล
        context.read<HomeController>().updateSelectedMenu(title);
      },
      child: Card(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 40),
            Text(title),
          ],
        ),
      ),
    );
  }
}