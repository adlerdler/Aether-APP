import 'dart:math' show cos, sin;
import 'dart:ui';

import 'package:material_ui/material_ui.dart';

class AetherHeader extends StatelessWidget {
  const AetherHeader({
    super.key,
    this.trailing,
    this.onTrailingTap,
  });

  final Widget? trailing;
  final VoidCallback? onTrailingTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
      child: Row(
        children: [
          const _SunburstIcon(),
          const Spacer(),
          if (trailing != null)
            _GlassIconButton(onTap: onTrailingTap, child: trailing!),
        ],
      ),
    );
  }
}

class _GlassIconButton extends StatelessWidget {
  const _GlassIconButton({this.onTap, required this.child});

  final VoidCallback? onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: ClipOval(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
            child: Container(
              width: 44,
              height: 44,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.12),
                border: Border.all(color: Colors.white.withValues(alpha: 0.25)),
              ),
              child: child,
            ),
          ),
        ),
      ),
    );
  }
}

class _SunburstIcon extends StatelessWidget {
  const _SunburstIcon();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(36, 36),
      painter: _SunburstPainter(),
    );
  }
}

class _SunburstPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round;

    const rayCount = 16;
    final radius = size.shortestSide / 2;
    for (var i = 0; i < rayCount; i++) {
      final angle = (i / rayCount) * 3.14159265 * 2;
      final inner = radius * 0.35;
      final outer = radius;
      canvas.drawLine(
        center + Offset(inner * cos(angle), inner * sin(angle)),
        center + Offset(outer * cos(angle), outer * sin(angle)),
        paint,
      );
    }
    canvas.drawCircle(
      center,
      radius * 0.12,
      Paint()..color = Colors.white,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}