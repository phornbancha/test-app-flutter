// lib/features/home/widgets/news_item_widget.dart
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:trying_flutter/core/utils/app_spacing.dart';
import '../models/news_item_data.dart';

class NewsItemWidget extends StatelessWidget {
  final NewsItemData item;
  final VoidCallback onTap;

  const NewsItemWidget({
    super.key,
    required this.item,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 16.0),
      child: SizedBox(
        width: 256.0,
        child: Material(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12.0),
          elevation: 2.0,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CachedNetworkImage(
                  imageUrl: item.urlImage,
                  width: double.infinity,
                  height: 154.0,
                  fit: BoxFit.cover,
                  placeholder: (context, url) => SvgPicture.asset(
                    'assets/icon_default_image_news.svg',
                    width: double.infinity,
                    height: 154.0,
                    fit: BoxFit.cover,
                  ),
                  errorWidget: (context, url, error) => SvgPicture.asset(
                    'assets/icon_default_image_news.svg',
                    width: double.infinity,
                    height: 154.0,
                    fit: BoxFit.cover,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.titleName,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      AppGap.gapH4,
                      Text(
                        item.description,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
