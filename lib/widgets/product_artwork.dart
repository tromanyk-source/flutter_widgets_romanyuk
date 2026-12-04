import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_widgets_romanyuk/models/product.dart';

class ProductArtwork extends StatelessWidget {
  const ProductArtwork({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final style = _ArtworkStyle.forProduct(product);

    return LayoutBuilder(
      builder: (context, constraints) {
        final showLabel =
            constraints.maxWidth > 150 && constraints.maxHeight > 120;

        return Container(
          key: Key('product-artwork-${product.id}'),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [style.background, style.backgroundEnd],
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Positioned(
                top: -34,
                right: -14,
                child: _SoftCircle(color: style.glow, size: 150),
              ),
              Positioned(
                bottom: -58,
                left: -36,
                child: _SoftCircle(
                  color: style.glow.withValues(alpha: 0.55),
                  size: 148,
                ),
              ),
              Positioned.fill(
                child: CustomPaint(
                  painter: _ProductPainter(
                    type: style.type,
                    dark: style.dark,
                    main: style.main,
                    light: style.light,
                    accent: style.accent,
                  ),
                ),
              ),
              if (showLabel)
                Positioned(
                  left: 14,
                  bottom: 12,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.72),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      child: Text(
                        style.label,
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: style.dark,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.7,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _SoftCircle extends StatelessWidget {
  const _SoftCircle({required this.color, required this.size});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

class _ArtworkStyle {
  const _ArtworkStyle({
    required this.type,
    required this.label,
    required this.background,
    required this.backgroundEnd,
    required this.glow,
    required this.dark,
    required this.main,
    required this.light,
    required this.accent,
  });

  final _ProductType type;
  final String label;
  final Color background;
  final Color backgroundEnd;
  final Color glow;
  final Color dark;
  final Color main;
  final Color light;
  final Color accent;

  static _ArtworkStyle forProduct(Product product) {
    return switch (product.id) {
      'P001' => const _ArtworkStyle(
        type: _ProductType.headphones,
        label: 'АУДІО',
        background: Color(0xFFE8E8E1),
        backgroundEnd: Color(0xFFDCE3DC),
        glow: Color(0xFFD0D8CE),
        dark: Color(0xFF414D45),
        main: Color(0xFF68796D),
        light: Color(0xFF9BA99C),
        accent: Color(0xFFC7B7A3),
      ),
      'P002' => const _ArtworkStyle(
        type: _ProductType.lamp,
        label: 'ДЛЯ ДОМУ',
        background: Color(0xFFECE8E0),
        backgroundEnd: Color(0xFFE4E2D8),
        glow: Color(0xFFDCD3C5),
        dark: Color(0xFF565C51),
        main: Color(0xFF93816A),
        light: Color(0xFFC5B49B),
        accent: Color(0xFFE0CDA5),
      ),
      _ => const _ArtworkStyle(
        type: _ProductType.bottle,
        label: 'ЩОДНЯ',
        background: Color(0xFFE5EAE5),
        backgroundEnd: Color(0xFFDDE5E0),
        glow: Color(0xFFCCD9D0),
        dark: Color(0xFF45574C),
        main: Color(0xFF799080),
        light: Color(0xFFB8C9BB),
        accent: Color(0xFFD2DCCF),
      ),
    };
  }
}

enum _ProductType { headphones, lamp, bottle }

class _ProductPainter extends CustomPainter {
  const _ProductPainter({
    required this.type,
    required this.dark,
    required this.main,
    required this.light,
    required this.accent,
  });

  final _ProductType type;
  final Color dark;
  final Color main;
  final Color light;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = math.min(size.width / 280, size.height / 190);
    canvas
      ..save()
      ..translate(size.width / 2, size.height / 2 - 2)
      ..scale(scale);

    switch (type) {
      case _ProductType.headphones:
        _paintHeadphones(canvas);
      case _ProductType.lamp:
        _paintLamp(canvas);
      case _ProductType.bottle:
        _paintBottle(canvas);
    }

    canvas.restore();
  }

  void _paintHeadphones(Canvas canvas) {
    canvas.drawOval(
      Rect.fromCenter(center: const Offset(0, 64), width: 150, height: 18),
      Paint()..color = dark.withValues(alpha: 0.12),
    );
    final band = Path()
      ..moveTo(-68, 15)
      ..cubicTo(-82, -96, 82, -96, 68, 15);
    canvas.drawPath(
      band,
      Paint()
        ..color = dark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 19
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawPath(
      band,
      Paint()
        ..color = light
        ..style = PaintingStyle.stroke
        ..strokeWidth = 5
        ..strokeCap = StrokeCap.round,
    );

    for (final side in const [-1.0, 1.0]) {
      final center = Offset(side * 70, 32);
      final cup = RRect.fromRectAndRadius(
        Rect.fromCenter(center: center, width: 43, height: 76),
        const Radius.circular(18),
      );
      canvas.drawRRect(cup, Paint()..color = dark);
      canvas.drawRRect(
        cup.deflate(5),
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [light, main],
          ).createShader(cup.outerRect),
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset(center.dx - side * 4, center.dy),
            width: 9,
            height: 39,
          ),
          const Radius.circular(5),
        ),
        Paint()..color = accent.withValues(alpha: 0.8),
      );
    }
  }

  void _paintLamp(Canvas canvas) {
    canvas.drawOval(
      Rect.fromCenter(center: const Offset(0, 62), width: 112, height: 16),
      Paint()..color = dark.withValues(alpha: 0.13),
    );
    final stem = Path()
      ..moveTo(0, 52)
      ..lineTo(-18, 10)
      ..lineTo(14, -30)
      ..lineTo(25, -50);
    canvas.drawPath(
      stem,
      Paint()
        ..color = dark
        ..style = PaintingStyle.stroke
        ..strokeWidth = 12
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
    canvas.drawPath(
      stem,
      Paint()
        ..color = light
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    final shade = Path()
      ..moveTo(-12, -48)
      ..lineTo(-48, -76)
      ..quadraticBezierTo(-51, -79, -46, -80)
      ..lineTo(44, -80)
      ..quadraticBezierTo(49, -79, 46, -75)
      ..lineTo(20, -48)
      ..close();
    canvas.drawPath(
      shade,
      Paint()
        ..shader = LinearGradient(
          colors: [light, main],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ).createShader(shade.getBounds()),
    );
    canvas.drawLine(
      const Offset(-45, -49),
      const Offset(19, -49),
      Paint()
        ..color = dark
        ..strokeWidth = 6
        ..strokeCap = StrokeCap.round,
    );
    canvas.drawCircle(const Offset(2, -36), 10, Paint()..color = accent);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTRB(-52, 48, 52, 63),
        const Radius.circular(8),
      ),
      Paint()
        ..shader = LinearGradient(
          colors: [light, main],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ).createShader(const Rect.fromLTRB(-52, 48, 52, 63)),
    );
  }

  void _paintBottle(Canvas canvas) {
    canvas.drawOval(
      Rect.fromCenter(center: const Offset(0, 68), width: 94, height: 15),
      Paint()..color = dark.withValues(alpha: 0.12),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTRB(-21, -71, 21, -42),
        const Radius.circular(7),
      ),
      Paint()..color = dark,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTRB(-25, -86, 25, -67),
        const Radius.circular(7),
      ),
      Paint()
        ..shader = LinearGradient(
          colors: [light, main],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ).createShader(const Rect.fromLTRB(-25, -86, 25, -67)),
    );

    final body = RRect.fromRectAndRadius(
      const Rect.fromLTRB(-43, -49, 43, 69),
      const Radius.circular(28),
    );
    canvas.drawRRect(
      body,
      Paint()
        ..shader = LinearGradient(
          colors: [light, main, dark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ).createShader(body.outerRect),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTRB(-27, -34, -17, 47),
        const Radius.circular(8),
      ),
      Paint()..color = Colors.white.withValues(alpha: 0.32),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTRB(-35, 37, 35, 48),
        const Radius.circular(5),
      ),
      Paint()..color = accent.withValues(alpha: 0.9),
    );
  }

  @override
  bool shouldRepaint(covariant _ProductPainter oldDelegate) =>
      type != oldDelegate.type ||
      dark != oldDelegate.dark ||
      main != oldDelegate.main ||
      light != oldDelegate.light ||
      accent != oldDelegate.accent;
}
