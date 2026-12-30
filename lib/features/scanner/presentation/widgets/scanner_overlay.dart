import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';

class ScannerOverlay extends StatelessWidget {
 const ScannerOverlay({super.key});

  final double cornerSize = 35;
  final double borderWidth = 4;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: CustomPaint(
        painter: ScannerOverlayPainter(
          cornerSize: cornerSize,
          borderWidth: borderWidth,
        ),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class ScannerOverlayPainter extends CustomPainter {
  final double cornerSize;
  final double borderWidth;

  ScannerOverlayPainter({
    required this.cornerSize,
    required this.borderWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppColors.accent
      ..strokeWidth = borderWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    // Top Left
    canvas.drawLine(
      const Offset(0, 0),
      Offset(cornerSize, 0),
      paint,
    );
    canvas.drawLine(
      const Offset(0, 0),
      Offset(0, cornerSize),
      paint,
    );

    // Top Right
    canvas.drawLine(
      Offset(size.width, 0),
      Offset(size.width - cornerSize, 0),
      paint,
    );
    canvas.drawLine(
      Offset(size.width, 0),
      Offset(size.width, cornerSize),
      paint,
    );

    // Bottom Left
    canvas.drawLine(
      Offset(0, size.height),
      Offset(cornerSize, size.height),
      paint,
    );
    canvas.drawLine(
      Offset(0, size.height),
      Offset(0, size.height - cornerSize),
      paint,
    );

    // Bottom Right
    canvas.drawLine(
      Offset(size.width, size.height),
      Offset(size.width - cornerSize, size.height),
      paint,
    );
    canvas.drawLine(
      Offset(size.width, size.height),
      Offset(size.width, size.height - cornerSize),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant ScannerOverlayPainter oldDelegate) {
    return oldDelegate.cornerSize != cornerSize ||
        oldDelegate.borderWidth != borderWidth;
  }
}