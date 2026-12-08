import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../utils/geo.dart';
import 'ride_map.dart';

class _LatLngTween extends Tween<LatLng> {
  _LatLngTween({super.begin, super.end});
  @override
  LatLng lerp(double t) => Geo.lerp(begin!, end!, t);
}

/// Mock map drawn with a [CustomPainter]. No tiles, no API keys. The driver
/// marker glides between updates.
class CanvasMapView extends StatefulWidget {
  const CanvasMapView({super.key, required this.markers});
  final MapMarkers markers;

  @override
  State<CanvasMapView> createState() => _CanvasMapViewState();
}

class _CanvasMapViewState extends State<CanvasMapView> {
  double _heading = 0;

  @override
  void didUpdateWidget(CanvasMapView old) {
    super.didUpdateWidget(old);
    final a = old.markers.driver;
    final b = widget.markers.driver;
    if (a != null && b != null && a != b) _heading = Geo.heading(a, b);
  }

  @override
  Widget build(BuildContext context) {
    final m = widget.markers;
    return Semantics(
      label: 'Map',
      child: ClipRect(
        child: m.driver == null
            ? CustomPaint(
                painter: _MapPainter(m, null, 0), child: const SizedBox.expand())
            : TweenAnimationBuilder<LatLng>(
                tween: _LatLngTween(begin: m.driver, end: m.driver),
                duration: const Duration(milliseconds: 1200),
                curve: Curves.linear,
                builder: (_, animated, _) => CustomPaint(
                  painter: _MapPainter(m, animated, _heading),
                  child: const SizedBox.expand(),
                ),
              ),
      ),
    );
  }
}

class _MapPainter extends CustomPainter {
  _MapPainter(this.m, this.animatedDriver, this.heading);
  final MapMarkers m;
  final LatLng? animatedDriver;
  final double heading;

  @override
  void paint(Canvas canvas, Size size) {
    _paintBackground(canvas, size);

    final pts = <LatLng>[
      ?m.pickup,
      ?m.destination,
      ?m.driver,
      ...m.nearbyDrivers,
    ];
    if (pts.isEmpty) return;
    final project = _projector(pts, size);

    // Route pickup → destination (dashed, gently curved).
    if (m.showRoute && m.pickup != null && m.destination != null) {
      _dashedCurve(canvas, project(m.pickup!), project(m.destination!),
          Paint()
            ..color = AppColors.ink
            ..strokeWidth = 4
            ..style = PaintingStyle.stroke
            ..strokeCap = StrokeCap.round);
    }
    // Driver → target leg.
    if (animatedDriver != null && m.driverTarget != null) {
      canvas.drawLine(
          project(animatedDriver!),
          project(m.driverTarget!),
          Paint()
            ..color = AppColors.info
            ..strokeWidth = 4);
    }

    for (final d in m.nearbyDrivers) {
      final p = project(d);
      canvas.drawCircle(p, 7, Paint()..color = Colors.white);
      canvas.drawCircle(p, 5, Paint()..color = AppColors.inkMuted);
    }
    if (m.pickup != null) _pin(canvas, project(m.pickup!), AppColors.success, true);
    if (m.destination != null) {
      _pin(canvas, project(m.destination!), AppColors.error, false);
    }
    if (animatedDriver != null) _driver(canvas, project(animatedDriver!));
  }

  /// Equirectangular projection fitted to [pts] with padding.
  Offset Function(LatLng) _projector(List<LatLng> pts, Size size) {
    var minLat = pts.first.lat, maxLat = pts.first.lat;
    var minLng = pts.first.lng, maxLng = pts.first.lng;
    for (final p in pts) {
      minLat = math.min(minLat, p.lat);
      maxLat = math.max(maxLat, p.lat);
      minLng = math.min(minLng, p.lng);
      maxLng = math.max(maxLng, p.lng);
    }
    final midLat = (minLat + maxLat) / 2;
    final midLng = (minLng + maxLng) / 2;
    final cosLat = math.cos(midLat * math.pi / 180);
    final spanX = math.max((maxLng - minLng) * cosLat, 0.008);
    final spanY = math.max(maxLat - minLat, 0.008);
    const pad = 56.0;
    final scale = math.min(
      math.max(size.width - 2 * pad, 1) / spanX,
      math.max(size.height - 2 * pad, 1) / spanY,
    );
    final c = size.center(Offset.zero);
    return (p) => Offset(
          c.dx + (p.lng - midLng) * cosLat * scale,
          c.dy - (p.lat - midLat) * scale,
        );
  }

  void _paintBackground(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = const Color(0xFFE9EEF1));
    // Water + park blobs for a "map" feel.
    canvas.drawCircle(Offset(size.width * 0.92, size.height * 0.08),
        size.shortestSide * 0.35, Paint()..color = const Color(0xFFCFE3F1));
    canvas.drawCircle(Offset(size.width * 0.08, size.height * 0.75),
        size.shortestSide * 0.22, Paint()..color = const Color(0xFFD8EBD3));
    final road = Paint()
      ..color = Colors.white
      ..strokeWidth = 7;
    final minor = Paint()
      ..color = Colors.white
      ..strokeWidth = 3;
    for (var x = -size.height; x < size.width + size.height; x += 110) {
      canvas.drawLine(Offset(x, 0), Offset(x + size.height * 0.45, size.height), road);
    }
    for (var y = 20.0; y < size.height; y += 90) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y - 18), minor);
    }
  }

  void _dashedCurve(Canvas canvas, Offset a, Offset b, Paint paint) {
    final mid = Offset.lerp(a, b, 0.5)!;
    final normal = Offset(-(b.dy - a.dy), b.dx - a.dx) * 0.12;
    final path = Path()
      ..moveTo(a.dx, a.dy)
      ..quadraticBezierTo(mid.dx + normal.dx, mid.dy + normal.dy, b.dx, b.dy);
    for (final metric in path.computeMetrics()) {
      var d = 0.0;
      while (d < metric.length) {
        canvas.drawPath(metric.extractPath(d, math.min(d + 10, metric.length)), paint);
        d += 17;
      }
    }
  }

  void _pin(Canvas canvas, Offset p, Color color, bool round) {
    canvas.drawCircle(p, 13, Paint()..color = Colors.white);
    if (round) {
      canvas.drawCircle(p, 9, Paint()..color = color);
    } else {
      canvas.drawRRect(
          RRect.fromRectAndRadius(
              Rect.fromCenter(center: p, width: 18, height: 18),
              const Radius.circular(3)),
          Paint()..color = color);
    }
    canvas.drawCircle(p, 3, Paint()..color = Colors.white);
  }

  void _driver(Canvas canvas, Offset p) {
    canvas.drawCircle(p, 20, Paint()..color = AppColors.ink.withValues(alpha: 0.18));
    canvas.drawCircle(p, 15, Paint()..color = AppColors.ink);
    canvas.save();
    canvas.translate(p.dx, p.dy);
    canvas.rotate(heading * math.pi / 180);
    canvas.drawPath(
        Path()
          ..moveTo(0, -9)
          ..lineTo(7, 7)
          ..lineTo(0, 3)
          ..lineTo(-7, 7)
          ..close(),
        Paint()..color = Colors.white);
    canvas.restore();
  }

  @override
  bool shouldRepaint(_MapPainter old) =>
      old.m != m || old.animatedDriver != animatedDriver || old.heading != heading;
}
