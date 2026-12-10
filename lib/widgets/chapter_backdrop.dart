import 'package:material_ui/material_ui.dart';

import '../theme/wrapped_theme.dart';

/// Cinematic dark gradient backdrop with alternating lime/violet radial glow
/// and subtle geometric linework tailored per section index.
class ChapterBackdrop extends StatelessWidget {
  const ChapterBackdrop({
    super.key,
    required this.accent,
    required this.sectionIndex,
    required this.child,
  });

  final ChapterAccent accent;
  final int sectionIndex;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final primaryGlow = accent == ChapterAccent.lime
        ? WrappedColors.lime.withValues(alpha: 0.14)
        : WrappedColors.violet.withValues(alpha: 0.20);
    final secondaryGlow = accent == ChapterAccent.lime
        ? WrappedColors.violet.withValues(alpha: 0.11)
        : WrappedColors.lime.withValues(alpha: 0.08);

    final topRightAlign = sectionIndex.isEven
        ? const Alignment(0.85, -0.75)
        : const Alignment(-0.85, -0.65);
    final bottomAlign = sectionIndex.isEven
        ? const Alignment(-0.75, 0.85)
        : const Alignment(0.8, 0.8);

    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            WrappedColors.canvasBase,
            WrappedColors.canvasMid,
            Color(0xFF0E0D1A),
          ],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: topRightAlign,
                  radius: 1.05,
                  colors: [
                    primaryGlow,
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: bottomAlign,
                  radius: 0.95,
                  colors: [
                    secondaryGlow,
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          IgnorePointer(
            child: CustomPaint(
              painter: _GeometricAccentPainter(
                accent: WrappedColors.accentColor(accent),
                variant: sectionIndex,
              ),
            ),
          ),
          child,
        ],
      ),
    );
  }
}

class _GeometricAccentPainter extends CustomPainter {
  const _GeometricAccentPainter({
    required this.accent,
    required this.variant,
  });

  final Color accent;
  final int variant;

  @override
  void paint(Canvas canvas, Size size) {
    final ringPaint = Paint()
      ..color = accent.withValues(alpha: 0.09)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    final hairlinePaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.04)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    final center = variant.isEven
        ? Offset(size.width * 0.88, size.height * 0.22)
        : Offset(size.width * 0.14, size.height * 0.78);

    final baseRadius = size.shortestSide * 0.42;
    canvas.drawCircle(center, baseRadius, ringPaint);
    canvas.drawCircle(center, baseRadius * 0.68, hairlinePaint);

    // Subtle editorial horizontal alignment rule near bottom corner.
    final yLine = variant.isEven ? size.height * 0.86 : size.height * 0.16;
    canvas.drawLine(
      Offset(0, yLine),
      Offset(size.width, yLine),
      hairlinePaint,
    );
  }

  @override
  bool shouldRepaint(covariant _GeometricAccentPainter oldDelegate) =>
      oldDelegate.accent != accent || oldDelegate.variant != variant;
}
