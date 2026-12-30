import 'package:material_ui/material_ui.dart';

import 'package:meal_mark/core/extensions/context_extensions.dart';
import 'package:meal_mark/core/theme/app_colors.dart';

/// Decorative plate that sets itself when it appears: the plate zooms in, the
/// fork and knife slide in from the edges, and a check marks the meal.
class MarkedPlate extends StatelessWidget {
  const MarkedPlate({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final isStill = MediaQuery.disableAnimationsOf(context);

    return ExcludeSemantics(
      child: TweenAnimationBuilder(
        tween: Tween<double>(begin: 0, end: 1),
        duration: isStill ? Duration.zero : const Duration(milliseconds: 1600),
        builder: (_, progress, _) => CustomPaint(
          size: Size.infinite,
          painter: _MarkedPlatePainter(progress, colors),
        ),
      ),
    );
  }
}

/// Draws on a canvas one unit wide, centered on the plate.
class _MarkedPlatePainter extends CustomPainter {
  const _MarkedPlatePainter(this.progress, this.colors);

  // Each part starts before the last one ends.
  static const _zoom = Interval(0, 0.5, curve: Curves.easeOutBack);
  static const _slide = Interval(0.25, 0.7, curve: Curves.easeOutCubic);
  static const _mark = Interval(0.65, 1, curve: Curves.easeInOutCubic);

  /// Where the fork and knife rest, from the center.
  static const _cutleryOffset = 0.44;

  final double progress;
  final AppColors colors;

  @override
  void paint(Canvas canvas, Size size) {
    canvas
      ..translate(size.width / 2, size.height / 2)
      ..scale(size.shortestSide);

    _paintFaded(canvas, const Interval(0, 0.3).transform(progress), () {
      _paintPlate(canvas, 0.5 + 0.5 * _zoom.transform(progress));
    });

    final slide = _slide.transform(progress);
    final edge = size.width / 2 / size.shortestSide + 0.1;
    final x = edge + (_cutleryOffset - edge) * slide;
    _paintFaded(canvas, slide, () {
      _paintFork(canvas, Offset(-x, 0));
      _paintKnife(canvas, Offset(x, 0));
    });

    _paintCheck(canvas, _mark.transform(progress));
  }

  /// Fades shapes as one, so they do not show through each other.
  void _paintFaded(Canvas canvas, double opacity, VoidCallback paint) {
    if (opacity == 0) return;
    if (opacity == 1) return paint();
    canvas.saveLayer(
      null,
      Paint()..color = AppColors.softBlack.withValues(alpha: opacity),
    );
    paint();
    canvas.restore();
  }

  void _paintPlate(Canvas canvas, double scale) {
    final rim = _stroke(AppColors.softBlack.withValues(alpha: 0.14), 0.006);
    canvas
      ..drawCircle(Offset.zero, 0.35 * scale, Paint()..color = colors.plate)
      ..drawCircle(Offset.zero, 0.27 * scale, rim)
      ..drawCircle(Offset.zero, 0.19 * scale, Paint()..color = colors.accent);
  }

  void _paintFork(Canvas canvas, Offset center) {
    final head = Path()
      ..moveTo(-0.036, -0.25)
      ..lineTo(-0.036, -0.13)
      ..arcToPoint(
        const Offset(0.036, -0.13),
        radius: const Radius.circular(0.036),
        clockwise: false,
      )
      ..lineTo(0.036, -0.25)
      ..moveTo(0, -0.25)
      ..lineTo(0, -0.1);
    canvas
      ..drawPath(head.shift(center), _stroke(colors.onBrand, 0.016))
      ..drawLine(
        center + const Offset(0, -0.09),
        center + const Offset(0, 0.25),
        _stroke(colors.onBrand, 0.026),
      );
  }

  void _paintKnife(Canvas canvas, Offset center) {
    final blade = Path()
      ..moveTo(-0.013, -0.26)
      ..cubicTo(0.03, -0.24, 0.045, -0.12, 0.04, 0.02)
      ..lineTo(-0.013, 0.02)
      ..close();
    canvas
      ..drawPath(blade.shift(center), Paint()..color = colors.onBrand)
      ..drawLine(
        center,
        center + const Offset(0, 0.25),
        _stroke(colors.onBrand, 0.026),
      );
  }

  void _paintCheck(Canvas canvas, double amount) {
    if (amount == 0) return;
    final check = Path()
      ..moveTo(-0.085, 0.005)
      ..lineTo(-0.025, 0.065)
      ..lineTo(0.09, -0.06);
    final metric = check.computeMetrics().single;
    canvas.drawPath(
      metric.extractPath(0, metric.length * amount),
      _stroke(AppColors.softBlack, 0.034),
    );
  }

  Paint _stroke(Color color, double width) => Paint()
    ..color = color
    ..style = PaintingStyle.stroke
    ..strokeWidth = width
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round;

  @override
  bool shouldRepaint(_MarkedPlatePainter old) =>
      old.progress != progress || old.colors != colors;
}
