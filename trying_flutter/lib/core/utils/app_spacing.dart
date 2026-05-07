// lib/core/utils/app_spacing.dart
import 'package:flutter/material.dart';

/// Design token สำหรับระยะห่าง — เหมือน dimens.xml ใน Android
/// ใช้ prefix 'AppGap' เพื่อให้ IDE auto-suggest ได้ง่าย
class AppGap {
  // แนวนอน (Width)
  static const gapW4 = SizedBox(width: 4);
  static const gapW8 = SizedBox(width: 8);
  static const gapW12 = SizedBox(width: 12);
  static const gapW16 = SizedBox(width: 16);
  static const gapW24 = SizedBox(width: 24);

  // แนวตั้ง (Height)
  static const gapH4 = SizedBox(height: 4);
  static const gapH8 = SizedBox(height: 8);
  static const gapH12 = SizedBox(height: 12);
  static const gapH16 = SizedBox(height: 16);
  static const gapH20 = SizedBox(height: 20);
  static const gapH24 = SizedBox(height: 24);
  static const gapH32 = SizedBox(height: 32);
}
