import 'package:material_ui/material_ui.dart';

import '../theme/alterra_theme.dart';

/// Símbolo minimalista de montañas y wordmark editorial `alterra.`.
class AlterraWordmark extends StatelessWidget {
  const AlterraWordmark({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final markWidth = compact ? 26.0 : 32.0;
    final markHeight = compact ? 18.0 : 22.0;
    final fontSize = compact ? 20.0 : 24.0;

    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        CustomPaint(
          size: Size(markWidth, markHeight),
          painter: const _MountainMarkPainter(),
        ),
        SizedBox(width: compact ? 8 : 10),
        Text.rich(
          const TextSpan(
            children: [
              TextSpan(
                text: 'alterra',
                style: TextStyle(color: AlterraColors.limestone),
              ),
              TextSpan(
                text: '.',
                style: TextStyle(color: AlterraColors.sandGold),
              ),
            ],
          ),
          style: TextStyle(
            fontFamily: 'serif',
            fontSize: fontSize,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.6,
            height: 1.0,
          ),
        ),
      ],
    );
  }
}

class _MountainMarkPainter extends CustomPainter {
  const _MountainMarkPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final ridgePaint = Paint()
      ..color = AlterraColors.limestone
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.9
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final secondaryPaint = Paint()
      ..color = AlterraColors.sandGold
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final mainPeak = Path()
      ..moveTo(w * 0.04, h * 0.86)
      ..lineTo(w * 0.40, h * 0.16)
      ..lineTo(w * 0.72, h * 0.86);

    final secondPeak = Path()
      ..moveTo(w * 0.48, h * 0.62)
      ..lineTo(w * 0.68, h * 0.30)
      ..lineTo(w * 0.96, h * 0.86);

    final horizon = Path()
      ..moveTo(w * 0.04, h * 0.86)
      ..lineTo(w * 0.96, h * 0.86);

    canvas.drawPath(secondPeak, secondaryPaint);
    canvas.drawPath(mainPeak, ridgePaint);
    canvas.drawPath(horizon, ridgePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
