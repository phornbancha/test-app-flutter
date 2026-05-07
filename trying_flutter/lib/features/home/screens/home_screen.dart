// lib/features/home/screens/home_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:trying_flutter/core/utils/app_spacing.dart';
import '../controllers/home_controller.dart';
import '../models/news_item_data.dart';
import '../widgets/news_item_widget.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final homeController = context.watch<HomeController>();

    return Scaffold(
      body: SafeArea(
        child: homeController.isLoading
            ? const Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const _HomeHeaderLogo(),
                    const _HomeCardHello(),
                    Text(
                      'Selected: ${homeController.selectedMenu}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    AppGap.gapH20,
                    _HomeNewsContent(newsList: homeController.newsList),
                  ],
                ),
              ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// Private Sub-Widgets (เหมือนแยก @Composable ย่อยๆ ใน Jetpack Compose)
// ---------------------------------------------------------------------------

class _HomeHeaderLogo extends StatelessWidget {
  const _HomeHeaderLogo();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SvgPicture.asset('assets/icon_home_head_title.svg', width: 120),
          AppGap.gapH8,
          const Text(
            'Welcome to TeamLink',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

class _HomeCardHello extends StatelessWidget {
  const _HomeCardHello();

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.blue,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Good Afternoon',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            AppGap.gapH8,
            Row(
              children: [
                SvgPicture.asset('assets/icon_home_morning.svg', width: 24),
                AppGap.gapW8,
                const Text(
                  'Monday, 7 Aug 2023',
                  style: TextStyle(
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
}

class _HomeNewsContent extends StatelessWidget {
  final List<NewsItemData> newsList;

  const _HomeNewsContent({required this.newsList});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'News & Announcement',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        AppGap.gapH12,
        SizedBox(
          height: 240,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: newsList.length,
            itemBuilder: (context, index) {
              final item = newsList[index];
              return NewsItemWidget(
                item: item,
                onTap: () {
                  debugPrint('คลิกข่าว: ${item.titleName}');
                  // TODO: Navigator.push ไปหน้า Detail
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
