import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/home_controller.dart';
import '../utils/app_spacing.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../models/news_item_data.dart';
import '../widgets/news_item_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // ดึง Controller มาใช้งาน
    final homeController = context.watch<HomeController>();

    return Scaffold(
      body: SafeArea(
        child: homeController.isLoading
            ? const Center(
                child: CircularProgressIndicator(),
              ) // ถ้าโหลดอยู่โชว์วงกลม
            : SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // logo headder
                    _buildHomeHeaderLogo(),

                    // card good afternoon
                    _buildHomeCardHello(),
                    Text(
                      'Selected: ${homeController.selectedMenu}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    _buildHomeNewsContent(homeController.newsList)
                  
                  ],
                ),
              ),
      ),
    );
  }

  Widget _buildHomeHeaderLogo() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.max,
        children: [
          SvgPicture.asset('assets/icon_home_head_title.svg', width: 120),
          AppGap.gapH8,
          Text(
            'Welcome to TeamLink',
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildHomeCardHello() {
    return Card(
      color: Colors.blue,
      child: Padding(
        padding: const EdgeInsets.only(
          left: 12.0,
          top: 16.0,
          bottom: 16.0,
          right: 12.0,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.max,
          children: [
            AppGap.gapW16,
            Text(
              'Good Afternoon',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            AppGap.gapW16,
            Row(
              children: [
                SvgPicture.asset('assets/icon_home_morning.svg', width: 24),
                AppGap.gapW8,
                Text(
                  'Monday, 7 Aug 2023',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.normal,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHomeNewsContent(List<NewsItemData> newsList) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.max,
      children: [
        Text(
          'News & Announcement',
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        AppGap.gapH12,
        SizedBox(
          // ⚠️ สำคัญมาก: ต้องกำหนดความสูงตายตัวให้ Horizontal ListView
          // คำนวณจากรูป 154 + ตัวหนังสือประมาณ 70-80 = ให้ความสูงสัก 240
          height: 240,
          child: ListView.builder(
            // scrollDirection คือตัวกำหนดให้เลื่อนแนวนอน (เหมือน LinearLayoutManager.HORIZONTAL)
            scrollDirection: Axis.horizontal,

            itemCount: newsList.length,
            itemBuilder: (context, index) {
              final item = newsList[index];

              return NewsItemWidget(
                item: item,
                onTap: () {
                  // Action เมื่อผู้ใช้กดที่การ์ดข่าว (เหมือน newsMenuClickListener)
                  debugPrint("คลิกข่าว: ${item.titleName}");
                  // TODO: Navigator.push ไปหน้า Detail
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildMenuCard(
    BuildContext context,
    IconData icon,
    String title,
    Color color,
  ) {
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
