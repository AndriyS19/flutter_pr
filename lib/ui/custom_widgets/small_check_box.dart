import 'package:flutter/material.dart';

import '../theme/colors.dart';

class SmallCheckBox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool?> onChanged;
  final double size;
  final double strokeWidth;

  const SmallCheckBox({
    super.key,
    required this.value,
    required this.onChanged,
    this.size = 20,
    this.strokeWidth = 1.5, // <<< makes the check thick
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8.0, bottom: 8.0, top: 8.0),
      child: InkWell(
        onTap: () => onChanged(!value),
        borderRadius: BorderRadius.circular(4),
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
              color: grayDivider,
              width: 1.5,
            ),
            borderRadius: BorderRadius.circular(4),
          ),
          child: value
              ? CustomPaint(
            painter: _BoldCheckPainter(
              color: tertiary700, // purple
              strokeWidth: strokeWidth,
            ),
          )
              : null,
        ),
      ),
    );
  }
}

class _BoldCheckPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;

  _BoldCheckPainter({required this.color, required this.strokeWidth});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final path = Path();
    path.moveTo(size.width * 0.25, size.height * 0.52);
    path.lineTo(size.width * 0.45, size.height * 0.70);
    path.lineTo(size.width * 0.78, size.height * 0.30);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
