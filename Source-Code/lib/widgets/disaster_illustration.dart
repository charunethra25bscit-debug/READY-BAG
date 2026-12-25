import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../models/disaster_guide.dart';
import '../theme/app_theme.dart';

class DisasterIllustration extends StatelessWidget {
  const DisasterIllustration({super.key, required this.guide, this.height = 172});

  final DisasterGuide guide;
  final double height;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: SizedBox(
        width: double.infinity,
        height: height,
        child: Stack(
          fit: StackFit.expand,
          children: [
            CustomPaint(
              painter: _DisasterScenePainter(
                id: guide.id,
                accent: guide.accentColor,
              ),
            ),
            // Subtle bottom scrim for crisp caption readability
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.fromLTRB(16, 26, 16, 12),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      AppTheme.navyDark.withValues(alpha: 0.78),
                    ],
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(guide.icon, color: Colors.white, size: 18),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            guide.title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.2,
                            ),
                          ),
                          Text(
                            guide.subtitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Color(0xFFDBEAFE),
                              fontSize: 11.5,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DisasterScenePainter extends CustomPainter {
  _DisasterScenePainter({required this.id, required this.accent});

  final String id;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final bg = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color.lerp(AppTheme.navyDark, accent, 0.28)!,
          Color.lerp(AppTheme.navyPrimary, accent, 0.52)!,
        ],
      ).createShader(rect);
    canvas.drawRect(rect, bg);

    switch (id) {
      case 'flood':
        _paintFlood(canvas, size);
      case 'earthquake':
        _paintEarthquake(canvas, size);
      case 'cyclone':
        _paintCyclone(canvas, size);
      case 'wildfire':
        _paintFire(canvas, size);
      case 'landslide':
        _paintLandslide(canvas, size);
      case 'tsunami':
        _paintTsunami(canvas, size);
      case 'heatwave':
        _paintHeatwave(canvas, size);
      default:
        _paintLightning(canvas, size);
    }
  }

  void _paintFlood(Canvas canvas, Size size) {
    // Diagonal rain streaks
    final rain = Paint()
      ..color = Colors.white.withValues(alpha: 0.24)
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < 16; i++) {
      final x = (i / 15) * size.width;
      final y = (i.isEven ? 14.0 : 32.0);
      canvas.drawLine(Offset(x, y), Offset(x - 10, y + 26), rain);
    }

    // Small safe house silhouette on hill
    final hill = Path()
      ..moveTo(size.width * 0.52, size.height)
      ..quadraticBezierTo(
        size.width * 0.72,
        size.height * 0.34,
        size.width,
        size.height * 0.56,
      )
      ..lineTo(size.width, size.height)
      ..close();
    canvas.drawPath(hill, Paint()..color = AppTheme.navyDark.withValues(alpha: 0.55));

    final house = Paint()..color = Colors.white.withValues(alpha: 0.9);
    final hx = size.width * 0.7;
    final hy = size.height * 0.38;
    canvas.drawRect(Rect.fromLTWH(hx, hy, 28, 22), house);
    final roof = Path()
      ..moveTo(hx - 6, hy)
      ..lineTo(hx + 14, hy - 14)
      ..lineTo(hx + 34, hy)
      ..close();
    canvas.drawPath(roof, house);

    // Layered flood waves
    for (var layer = 0; layer < 3; layer++) {
      final baseY = size.height * (0.58 + layer * 0.12);
      final wave = Path()..moveTo(0, baseY);
      for (var x = 0.0; x <= size.width; x += 24) {
        final y = baseY + math.sin((x / 55) + layer * 1.4) * 7;
        wave.lineTo(x, y);
      }
      wave
        ..lineTo(size.width, size.height)
        ..lineTo(0, size.height)
        ..close();
      canvas.drawPath(
        wave,
        Paint()
          ..color = const Color(0xFF93C5FD).withValues(alpha: 0.25 + layer * 0.14),
      );
    }
  }

  void _paintEarthquake(Canvas canvas, Size size) {
    // Ground layers
    canvas.drawRect(
      Rect.fromLTWH(0, size.height * 0.62, size.width, size.height * 0.38),
      Paint()..color = AppTheme.navyDark.withValues(alpha: 0.5),
    );
    // Seismic crack line
    final crack = Path()
      ..moveTo(size.width * 0.48, size.height * 0.62)
      ..lineTo(size.width * 0.44, size.height * 0.72)
      ..lineTo(size.width * 0.51, size.height * 0.82)
      ..lineTo(size.width * 0.46, size.height);
    canvas.drawPath(
      crack,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.4)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );

    // Seismograph wave across sky
    final wave = Path();
    final midY = size.height * 0.36;
    wave.moveTo(0, midY);
    final points = <double>[
      0.0, 0.0, 0.05, -0.05, 0.12, -0.18, 0.28, -0.35, 0.42, -0.3, 0.22,
      -0.14, 0.08, -0.04, 0.02, 0.0,
    ];
    for (var i = 0; i < points.length; i++) {
      final x = (i / (points.length - 1)) * size.width;
      final y = midY + points[i] * size.height * 0.85;
      wave.lineTo(x, y);
    }
    canvas.drawPath(
      wave,
      Paint()
        ..color = const Color(0xFFFCD34D)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3.2
        ..strokeJoin = StrokeJoin.round,
    );

    // Concentric ripple rings
    for (var r = 1; r <= 3; r++) {
      canvas.drawCircle(
        Offset(size.width * 0.48, size.height * 0.62),
        r * 24.0,
        Paint()
          ..color = Colors.white.withValues(alpha: 0.22 - r * 0.05)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2,
      );
    }
  }

  void _paintCyclone(Canvas canvas, Size size) {
    final center = Offset(size.width * 0.62, size.height * 0.44);
    for (var i = 0; i < 4; i++) {
      final radius = 22.0 + i * 20;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        i * 0.9,
        math.pi * 1.45,
        false,
        Paint()
          ..color = Colors.white.withValues(alpha: 0.55 - i * 0.1)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 4.5 - i * 0.6
          ..strokeCap = StrokeCap.round,
      );
    }
    // Eye
    canvas.drawCircle(center, 9, Paint()..color = AppTheme.navyDark.withValues(alpha: 0.6));
    // Horizontal wind lines
    final wind = Paint()
      ..color = const Color(0xFFBFDBFE).withValues(alpha: 0.45)
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(20, size.height * 0.28), Offset(115, size.height * 0.28), wind);
    canvas.drawLine(Offset(38, size.height * 0.42), Offset(145, size.height * 0.42), wind);
    canvas.drawLine(Offset(18, size.height * 0.58), Offset(98, size.height * 0.58), wind);
  }

  void _paintFire(Canvas canvas, Size size) {
    // Distant hills
    final ridge = Path()
      ..moveTo(0, size.height * 0.72)
      ..quadraticBezierTo(size.width * 0.3, size.height * 0.48, size.width * 0.65, size.height * 0.68)
      ..quadraticBezierTo(size.width * 0.85, size.height * 0.52, size.width, size.height * 0.64)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(ridge, Paint()..color = AppTheme.navyDark.withValues(alpha: 0.55));

    // Stylized layered flame
    final fx = size.width * 0.62;
    final fy = size.height * 0.76;
    final outer = Path()
      ..moveTo(fx, fy - 96)
      ..quadraticBezierTo(fx + 52, fy - 42, fx + 34, fy)
      ..quadraticBezierTo(fx, fy + 16, fx - 34, fy)
      ..quadraticBezierTo(fx - 52, fy - 42, fx, fy - 96)
      ..close();
    canvas.drawPath(outer, Paint()..color = const Color(0xFFF97316));

    final inner = Path()
      ..moveTo(fx, fy - 58)
      ..quadraticBezierTo(fx + 26, fy - 24, fx + 18, fy)
      ..quadraticBezierTo(fx, fy + 10, fx - 18, fy)
      ..quadraticBezierTo(fx - 26, fy - 24, fx, fy - 58)
      ..close();
    canvas.drawPath(inner, Paint()..color = const Color(0xFFFDE047));

    // Embers
    final ember = Paint()..color = const Color(0xFFFED7AA);
    for (final pt in const [
      Offset(0.25, 0.28),
      Offset(0.38, 0.20),
      Offset(0.49, 0.34),
      Offset(0.77, 0.22),
      Offset(0.84, 0.36),
    ]) {
      canvas.drawCircle(Offset(pt.dx * size.width, pt.dy * size.height), 3.2, ember);
    }
  }

  void _paintLandslide(Canvas canvas, Size size) {
    // Steep mountain slope
    final slope = Path()
      ..moveTo(0, size.height * 0.16)
      ..lineTo(size.width * 0.84, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(slope, Paint()..color = AppTheme.navyDark.withValues(alpha: 0.55));

    // Debris boulders rolling downslope
    final rockPaint = Paint()..color = const Color(0xFFD6D3D1);
    canvas.drawCircle(Offset(size.width * 0.44, size.height * 0.34), 13, rockPaint);
    canvas.drawCircle(Offset(size.width * 0.56, size.height * 0.48), 18, rockPaint);
    canvas.drawCircle(Offset(size.width * 0.70, size.height * 0.62), 11, rockPaint);
    canvas.drawCircle(Offset(size.width * 0.80, size.height * 0.50), 7, rockPaint);

    // Motion arcs
    final arc = Paint()
      ..color = const Color(0xFFFCD34D).withValues(alpha: 0.65)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      Offset(size.width * 0.26, size.height * 0.22),
      Offset(size.width * 0.38, size.height * 0.30),
      arc,
    );
    canvas.drawLine(
      Offset(size.width * 0.38, size.height * 0.34),
      Offset(size.width * 0.50, size.height * 0.42),
      arc,
    );
  }

  void _paintTsunami(Canvas canvas, Size size) {
    final curl = Path()
      ..moveTo(0, size.height * 0.72)
      ..quadraticBezierTo(size.width * 0.36, size.height * 0.64, size.width * 0.52, size.height * 0.22)
      ..quadraticBezierTo(size.width * 0.70, size.height * 0.08, size.width * 0.76, size.height * 0.36)
      ..quadraticBezierTo(size.width * 0.60, size.height * 0.28, size.width * 0.58, size.height * 0.56)
      ..lineTo(size.width, size.height * 0.66)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(curl, Paint()..color = const Color(0xFF7DD3FC).withValues(alpha: 0.55));
  }

  void _paintHeatwave(Canvas canvas, Size size) {
    final sunCenter = Offset(size.width * 0.72, size.height * 0.36);
    canvas.drawCircle(
      sunCenter,
      54,
      Paint()..color = const Color(0xFFFDE68A).withValues(alpha: 0.2),
    );
    canvas.drawCircle(sunCenter, 32, Paint()..color = const Color(0xFFFBBF24));
    final ray = Paint()
      ..color = Colors.white.withValues(alpha: 0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.6;
    for (var i = 0; i < 3; i++) {
      final y = size.height * (0.42 + i * 0.14);
      final p = Path()..moveTo(20, y);
      for (var x = 20.0; x < size.width * 0.52; x += 18) {
        p.lineTo(x, y + math.sin(x / 18) * 6);
      }
      canvas.drawPath(p, ray);
    }
  }

  void _paintLightning(Canvas canvas, Size size) {
    final cloud = Paint()..color = Colors.white.withValues(alpha: 0.24);
    canvas.drawCircle(Offset(size.width * 0.42, 42), 28, cloud);
    canvas.drawCircle(Offset(size.width * 0.56, 36), 34, cloud);
    canvas.drawCircle(Offset(size.width * 0.70, 44), 26, cloud);

    final bolt = Path()
      ..moveTo(size.width * 0.58, 52)
      ..lineTo(size.width * 0.48, 92)
      ..lineTo(size.width * 0.56, 92)
      ..lineTo(size.width * 0.44, 144)
      ..lineTo(size.width * 0.68, 84)
      ..lineTo(size.width * 0.58, 84)
      ..close();
    canvas.drawPath(bolt, Paint()..color = const Color(0xFFFDE047));
  }

  @override
  bool shouldRepaint(covariant _DisasterScenePainter oldDelegate) =>
      oldDelegate.id != id || oldDelegate.accent != accent;
}
