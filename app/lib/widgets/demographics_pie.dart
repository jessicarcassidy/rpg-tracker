import 'dart:math' as math;

import 'package:flutter/material.dart';

/// A single demographics slice.
class PieSlice {
  final String label;
  final double pct; // relative weight (need not sum to 100)
  final Color color;
  const PieSlice(this.label, this.pct, this.color);
}

/// Pie of species demographics. Source: Location Detail `Pie` (conic gradient).
class DemographicsPie extends StatelessWidget {
  final List<PieSlice> data;
  final double size;
  const DemographicsPie({super.key, required this.data, this.size = 120});

  @override
  Widget build(BuildContext context) {
    return SizedBox(width: size, height: size, child: CustomPaint(painter: _PiePainter(data)));
  }
}

class _PiePainter extends CustomPainter {
  final List<PieSlice> data;
  _PiePainter(this.data);

  @override
  void paint(Canvas canvas, Size size) {
    final total = data.fold<double>(0, (s, d) => s + d.pct);
    if (total <= 0) return;
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    var start = -math.pi / 2;
    for (final d in data) {
      final sweep = (d.pct / total) * 2 * math.pi;
      canvas.drawArc(rect, start, sweep, true, Paint()..color = d.color..style = PaintingStyle.fill);
      start += sweep;
    }
  }

  @override
  bool shouldRepaint(covariant _PiePainter old) => old.data != data;
}
