import 'package:flutter/material.dart';

import '../../app/theme/app_colors.dart';
import '../../app/theme/app_dimens.dart';

/// First name only (author labels read as "Elara", not "Elara Nightwhisper").
String firstName(String name) {
  final t = name.trim();
  final i = t.indexOf(' ');
  return i < 0 ? t : t.substring(0, i);
}

/// Warm aged-paper palette for the Reader treatment (C17), tuned to sit inside
/// the dark RPG theme. Shared by Journal Detail's entry cards and the reader.
class Paper {
  static const bg = Color(0xFF26221A);
  static const bg2 = Color(0xFF2C2718);
  static const edge = Color(0x4DC9A84C); // accent @ 30%
  static const ink = Color(0xFFECE0C6);
  static const inkDim = Color(0xFFC3B491);
  static const inkMuted = Color(0xFF93855F);
}

/// A colored character name pill (author of a journal/entry).
Widget authorTag(String label, Color color) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(color: AppColors.tint(color, 0.15), borderRadius: BorderRadius.circular(AppRadius.pill)),
      child: Text(label, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: color)),
    );
