import 'dart:math';

import 'package:flutter/material.dart';

import '../checks/scoring.dart';
import 'theme.dart';

Color gradeColor(BuildContext context, Grade grade) => switch (grade) {
  Grade.a || Grade.b => context.status.ok,
  Grade.c || Grade.d => context.status.warn,
  Grade.e || Grade.f => context.status.bad,
};

/// A grade on a tinted square, or a cross for a site that is down.
class GradeBadge extends StatelessWidget {
  const GradeBadge(this.grade, {super.key, this.size = 44});

  final Grade? grade;
  final double size;

  @override
  Widget build(BuildContext context) {
    final color = grade == null
        ? context.status.bad
        : gradeColor(context, grade!);
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(size * 0.32),
      ),
      child: grade == null
          ? Icon(Icons.close_rounded, color: color, size: size * 0.5)
          : Text(
              grade!.letter,
              style: TextStyle(
                color: color,
                fontSize: size * 0.48,
                height: 1,
                fontWeight: FontWeight.w800,
              ),
            ),
    );
  }
}

/// The grade in a ring that fills up to the score.
class GradeRing extends StatelessWidget {
  const GradeRing(this.score, {super.key, this.size = 116});

  final Score score;
  final double size;

  @override
  Widget build(BuildContext context) {
    final color = gradeColor(context, score.grade);
    return TweenAnimationBuilder(
      tween: Tween<double>(begin: 0, end: score.total / 100),
      duration: const Duration(milliseconds: 900),
      curve: Curves.easeOutCubic,
      builder: (context, value, _) => CustomPaint(
        size: Size.square(size),
        painter: _RingPainter(
          value,
          color,
          context.colors.outline.withValues(alpha: 0.5),
        ),
        child: SizedBox.square(
          dimension: size,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                score.grade.letter,
                style: TextStyle(
                  color: color,
                  fontSize: size * 0.38,
                  height: 1,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${(value * 100).round()}',
                style: mono(
                  size: size * 0.12,
                  weight: FontWeight.w600,
                  color: context.colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter(this.value, this.color, this.track);
  final double value;
  final Color color;
  final Color track;

  @override
  void paint(Canvas canvas, Size size) {
    final width = size.width * 0.075;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = width;
    final rect = Offset.zero & size;
    canvas.drawArc(
      rect.deflate(width / 2),
      0,
      2 * pi,
      false,
      paint..color = track,
    );
    if (value <= 0) return;
    canvas.drawArc(
      rect.deflate(width / 2),
      -pi / 2,
      2 * pi * value,
      false,
      paint..color = color,
    );
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.value != value || old.color != color || old.track != track;
}
