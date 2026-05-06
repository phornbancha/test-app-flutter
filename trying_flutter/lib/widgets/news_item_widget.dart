// lib/widgets/news_item_widget.dart
import 'package:flutter/material.dart';
import 'package:trying_flutter/utils/app_spacing.dart';
import '../models/news_item_data.dart'; // Import Data Class มาใช้
import 'package:cached_network_image/cached_network_image.dart'; // import ตัวนี้
import 'package:flutter_svg/flutter_svg.dart';

class NewsItemWidget extends StatelessWidget {
  final NewsItemData item;
  final VoidCallback onTap;

  const NewsItemWidget({super.key, required this.item, required this.onTap});

  @override
  Widget build(BuildContext context) {
    // ... โค้ด Padding > SizedBox > Material ที่เราทำไว้ก่อนหน้านี้ ...
    return Padding(
      padding: const EdgeInsets.only(right: 16.0),
      child: SizedBox(
        width: 256.0,

        // Inner LinearLayout (newsItem) + Background
        // ใช้ Material + InkWell เพื่อให้มี Effect กระเพื่อมตอนกด และใส่พื้นหลัง
        child: Material(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.0), // รัศมีความโค้งของ Card
          elevation: 2.0, // ใส่เงาเล็กน้อยให้เหมือน Card
          clipBehavior:
              Clip.antiAlias, // สั่งให้ลูกๆ (เช่น รูป) ห้ามล้นขอบโค้งออกมา
          child: InkWell(
            onTap: onTap,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // cardImageView
                // 🌟 ส่วนรูปภาพที่อัปเดตมาใช้ CachedNetworkImage + SVG Placeholder
                CachedNetworkImage(
                  imageUrl: item.urlImage,
                  width: double.infinity,
                  height: 154.0,
                  fit: BoxFit.cover,
                  // ระหว่างโหลด ให้แสดง SVG
                  placeholder: (context, url) => SvgPicture.asset(
                    'assets/icon_default_image_news.svg', // แก้ชื่อไฟล์ตามที่คุณมี
                    width: double.infinity,
                    height: 154.0,
                    fit: BoxFit.cover,
                  ),
                  // ถ้าโหลดพัง (URL ผิด/ไม่มีเน็ต) ให้แสดง SVG
                  errorWidget: (context, url, error) => SvgPicture.asset(
                    'assets/icon_default_image_news.svg', 
                    width: double.infinity,
                    height: 154.0,
                    fit: BoxFit.cover,
                  ),
                ),
                Padding(
                  // padding="@dimen/padding_margin_small"
                  padding: const EdgeInsets.all(8.0), 
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      
                      // 5. textViewDashboardTitle
                      Text(
                        item.titleName,
                        maxLines: 1, // android:maxLines="1"
                        overflow: TextOverflow.ellipsis, // android:ellipsize="end"
                        style: const TextStyle(
                          fontSize: 16, // ปรับเทียบกับ CaptionSmall
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      
                      AppGap.gapH4, // ระยะห่างระหว่าง Title กับ Description
                      
                      // 6. textViewDashboardDescription
                      Text(
                        item.description,
                        maxLines: 1, // android:maxLines="1"
                        overflow: TextOverflow.ellipsis, // android:ellipsize="end"
                        style: const TextStyle(
                          fontSize: 12, // ปรับเทียบกับ CaptionVerySmall
                          color: Colors.black54,
                        ),
                      ),
                    ]
                  )
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
