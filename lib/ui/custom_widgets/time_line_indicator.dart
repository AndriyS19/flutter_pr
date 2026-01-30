import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:heimwatt_flutter/ui/theme/colors.dart'; 

class ProjectTimelineNarrow extends StatelessWidget {
  const ProjectTimelineNarrow({
    super.key,
    this.height = 120,
    this.width = 28,
    this.accent = const Color(0xFF8CC63E),   // lime
    this.capLight = const Color(0xFFEAF6B8), // light ring
    this.capMid   = const Color(0xFFBDE46A), // mid ring
    this.capDark  = const Color(0xFF6A9A11), // center
    this.muted    = const Color(0xFFBDBDBD), // grey
    this.iconPath = 'assets/icons/Check_badge.svg', 
  });

  final double height;
  final double width;
  final Color accent, capLight, capMid, capDark, muted;
  final String iconPath; 

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: Column(
        children: [
          Expanded(
            child: CustomPaint(
              size: Size.infinite,
              painter: _TimelinePainter(
                accent: accent,
                capLight: capLight,
                capMid: capMid,
                capDark: capDark,
                muted: muted,
              ),
            ),
          ),
          
          const SizedBox(height: 2),

          SvgPicture.asset(
            iconPath,
            width: 20, 
            height: 20,
            colorFilter: ColorFilter.mode(primary900, BlendMode.srcIn), 
          ),
        ],
      ),
    );
  }
}

class _TimelinePainter extends CustomPainter {
  _TimelinePainter({
    required this.accent,
    required this.capLight,
    required this.capMid,
    required this.capDark,
    required this.muted,
  });

  final Color accent, capLight, capMid, capDark, muted;

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;

    // --- proportions ---
    const topLine = 37.0;          
    const capOuter = 16.0;         
    const capMidR  = 12.0;         
    const capInner = 8.0;         
    const dashLen = 5.0, gap = 2.0;
    const lineW = 1.5, dashW = 1.5;
    const belowCapGap = 2.0;       

    // 1) solid lime top line (centered)
    final topPaint = Paint()
      ..color = accent
      ..strokeWidth = lineW
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(cx, 0), Offset(cx, topLine), topPaint);

    // 2) concentric green cap
    final capCenterY = topLine + capOuter / 2;
    
    final outerPaint = Paint()..color = capLight;
    canvas.drawCircle(Offset(cx, capCenterY), capOuter / 2, outerPaint);
    
    final midPaint = Paint()..color = capMid;
    canvas.drawCircle(Offset(cx, capCenterY), capMidR / 2, midPaint);
    
    final innerPaint = Paint()..color = capDark;
    canvas.drawCircle(Offset(cx, capCenterY), capInner / 2, innerPaint);

    // 3) dashed grey spine
    final dashedStart = capCenterY + capOuter / 2 + belowCapGap;
    
    final dashedEnd = size.height; 

    final dashPaint = Paint()
      ..color = muted.withValues(alpha: 0.75)
      ..strokeWidth = dashW
      ..strokeCap = StrokeCap.butt;

    double y = dashedStart;
    while (y < dashedEnd) {
      final y2 = math.min(y + dashLen, dashedEnd);
      canvas.drawLine(Offset(cx, y), Offset(cx, y2), dashPaint);
      y += dashLen + gap;
    }

    // 4) nodes on the dashed line
    void node(double frac, double d, [double opacity = 0.85]) {
      final ny = dashedStart + (dashedEnd - dashedStart) * frac;
      
      if (ny < dashedEnd) {
        final p = Paint()..color = muted.withValues(alpha: opacity);
        canvas.drawCircle(Offset(cx, ny), d / 2, p);
      }
    }
    
    node(0.18, 5, 0.7);  // small
    node(0.49, 8, 0.85); // big
    node(0.78, 5, 0.7);  // small
  }

  @override
  bool shouldRepaint(covariant _TimelinePainter old) =>
      old.accent != accent ||
      old.capLight != capLight ||
      old.capMid != capMid ||
      old.capDark != capDark ||
      old.muted != muted;
}