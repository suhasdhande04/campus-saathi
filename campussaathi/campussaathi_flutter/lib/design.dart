// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';

const ink = Color(0xff123b36);
const green = Color(0xff006858);
const muted = Color(0xff526c69);
const line = Color(0xffdce6df);
const mint = Color(0xffe3f5ed);
const paper = Color(0xfff5f8f5);
const amber = Color(0xff993f0c);
const pale = Color(0xffffebd8);
const title = TextStyle(
  fontWeight: FontWeight.w900,
  color: ink,
  fontSize: 22,
  letterSpacing: -.6,
);
const sub = TextStyle(fontSize: 13, height: 1.5, color: muted);
const gap = SizedBox(height: 12);
const small = SizedBox(height: 6);

Widget panel(Widget child, {Color color = Colors.white, double pad = 18}) =>
    Container(
      padding: EdgeInsets.all(pad),
      width: double.infinity,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color == Colors.white ? line : color),
      ),
      child: child,
    );

Widget tag(String text, {bool warn = false}) => Container(
  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
  decoration: BoxDecoration(
    color: warn ? pale : mint,
    borderRadius: BorderRadius.circular(20),
  ),
  child: Text(
    text,
    style: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w700,
      color: warn ? amber : green,
    ),
  ),
);

Widget choice(
  String label,
  List<String> options,
  String value,
  ValueChanged<String> changed, {
  String Function(String)? display,
}) => DropdownButtonFormField<String>(
  key: ValueKey('$label$value'),
  initialValue: value,
  isExpanded: true,
  decoration: InputDecoration(
    labelText: label,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
  ),
  items: [
    for (final o in options)
      DropdownMenuItem(
        value: o,
        child: Text(display?.call(o) ?? o, overflow: TextOverflow.ellipsis),
      ),
  ],
  onChanged: (v) {
    if (v != null) changed(v);
  },
);

class CampusBanner extends StatelessWidget {
  const CampusBanner({super.key});
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final wide = box.maxWidth > 570;
      final art = wide ? 305.0 : box.maxWidth * .38;
      return ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: DecoratedBox(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xff072f30), Color(0xff006556)],
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                right: wide ? 10 : -10,
                bottom: 0,
                width: art,
                height: art * .58,
                child: CustomPaint(painter: _Quad()),
              ),
              Padding(
                padding: EdgeInsets.fromLTRB(
                  wide ? 32 : 18,
                  wide ? 28 : 19,
                  wide ? 270 : 12,
                  wide ? 28 : 20,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'DEMO CAMPUS',
                      style: TextStyle(
                        fontWeight: FontWeight.w900,
                        color: Color(0xffc7f374),
                        fontSize: 11,
                        letterSpacing: 2.3,
                      ),
                    ),
                    gap,
                    Text(
                      'CampusSaathi',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: wide ? 43 : 27,
                        fontWeight: FontWeight.w900,
                        letterSpacing: -1,
                      ),
                    ),
                    small,
                    SizedBox(
                      width: wide ? 410 : box.maxWidth * .53,
                      child: Text(
                        'Find a facility. Flag a fault. Follow the fix.',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: wide ? 16 : 13,
                          height: 1.4,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

// Original illustration, drawn locally at any screen resolution.
class _Quad extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 310, size.height / 180);
    void rect(double x, double y, double w, double h, int c) =>
        canvas.drawRect(Rect.fromLTWH(x, y, w, h), Paint()..color = Color(c));
    void circle(double x, double y, double r, int c) =>
        canvas.drawCircle(Offset(x, y), r, Paint()..color = Color(c));
    const gold = 0xffffb657, wall = 0xfffff1cf, dark = 0xff0b493e;
    for (final (r, c) in [
      (106.0, 0xff087866),
      (86.0, 0xff259982),
      (64.0, 0xffd8ee86),
    ]) {
      circle(164, 127, r, c);
    }
    rect(31, 110, 260, 70, 0xff87d7b9);
    for (int x = 43; x < 285; x += 19) {
      for (int y = 119; y < 159; y += 19) {
        rect(x.toDouble(), y.toDouble(), 10, 10, 0xff146856);
      }
    }
    rect(164, 38, 2, 43, wall);
    canvas.drawPath(
      Path()
        ..moveTo(165, 38)
        ..lineTo(201, 38)
        ..lineTo(193, 48)
        ..lineTo(201, 57)
        ..lineTo(165, 57)
        ..close(),
      Paint()..color = const Color(gold),
    );
    rect(83, 111, 164, 70, wall);
    canvas.drawPath(
      Path()
        ..moveTo(69, 110)
        ..lineTo(165, 72)
        ..lineTo(261, 110)
        ..close(),
      Paint()..color = const Color(0xffedb560),
    );
    rect(89, 114, 152, 8, gold);
    rect(90, 173, 150, 8, gold);
    rect(100, 135, 17, 46, dark);
    rect(213, 135, 17, 46, dark);
    circle(165, 151, 21, dark);
    rect(144, 151, 42, 30, dark);
    for (final (x, y, r) in [
      (7.0, 180.0, 33.0),
      (38.0, 163.0, 30.0),
      (63.0, 181.0, 26.0),
      (272.0, 178.0, 28.0),
      (310.0, 159.0, 39.0),
    ]) {
      circle(x, y, r, 0xff053934);
    }
    for (final p in [const Offset(27, 72), const Offset(52, 51)]) {
      canvas.drawPath(
        Path()
          ..moveTo(p.dx, p.dy)
          ..relativeQuadraticBezierTo(7, -2, 11, 6)
          ..relativeQuadraticBezierTo(4, -8, 11, -6),
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.4
          ..color = const Color(0xff9edbc3),
      );
    }
  }

  @override
  bool shouldRepaint(_Quad oldDelegate) => false;
}
