import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'package:tablas_de_verdad_2025/class/circuit.dart';
import 'package:tablas_de_verdad_2025/const/colors.dart';

/// Colors of a drawn circuit, taken from the theme so it reads in light and
/// dark mode. "On" signals use the shared success green.
class CircuitPalette {
  const CircuitPalette({
    required this.ink,
    required this.muted,
    required this.wireOff,
    required this.wireOn,
    required this.gateFill,
    required this.inputOff,
    required this.inputOnFill,
    required this.onLabel,
  });

  factory CircuitPalette.of(ColorScheme scheme) {
    final on = successColor(scheme);
    return CircuitPalette(
      ink: scheme.onSurface,
      muted: scheme.onSurfaceVariant,
      wireOff: scheme.outline,
      wireOn: on,
      gateFill: scheme.surface,
      inputOff: scheme.surfaceContainerHighest,
      inputOnFill: on.withValues(alpha: 0.18),
      onLabel:
          scheme.brightness == Brightness.dark ? Colors.black : Colors.white,
    );
  }

  final Color ink;
  final Color muted;
  final Color wireOff;
  final Color wireOn;
  final Color gateFill;
  final Color inputOff;
  final Color inputOnFill;

  /// Text on the lit output LED.
  final Color onLabel;
}

/// Posición de un nodo del dibujo: una compuerta real o un punto de paso que
/// reserva un corredor horizontal para un cable que salta columnas.
class _Node {
  _Node.gate(this.gate, this.column) : source = gate!.id;
  _Node.waypoint(this.source, this.column) : gate = null;

  final Gate? gate;

  /// Compuerta cuya señal transporta este nodo.
  final int source;
  final int column;
  double y = 0;
  double height = 0;
  double width = 0;
  final predecessors = <_Node>[];

  bool get isWaypoint => gate == null;
}

/// Un tramo de cable entre dos columnas consecutivas.
class _Hop {
  _Hop(this.from, this.to, this.pin);

  final _Node from;
  final _Node to;

  /// Índice de la entrada de destino, o -1 si llega a un punto de paso.
  final int pin;
  double trackX = 0;
}

class CircuitLayout {
  CircuitLayout(this.circuit) {
    _build();
  }

  final Circuit circuit;
  final _nodes = <_Node>[];
  final _hops = <_Hop>[];
  final _columnX = <double>[];
  Size size = Size.zero;

  static const gateWidth = 56.0;
  static const bubble = 7.0;
  static const _inputSize = Size(48, 34);
  static const _gap = 22.0;
  static const _margin = 20.0;

  static bool _hasBubble(GateType type) =>
      type == GateType.not ||
      type == GateType.nand ||
      type == GateType.nor ||
      type == GateType.xnor;

  static double heightFor(Gate gate) => switch (gate.type) {
    GateType.input || GateType.constant => _inputSize.height,
    GateType.output => 34,
    GateType.not => 30,
    _ => math.max(40, gate.inputs.length * 18 + 8),
  };

  static double widthFor(Gate gate) => switch (gate.type) {
    GateType.input || GateType.constant => _inputSize.width,
    GateType.output => 34,
    GateType.not => 34 + bubble,
    _ => gateWidth + (_hasBubble(gate.type) ? bubble : 0),
  };

  void _build() {
    final gates = circuit.gates;
    final level = List<int>.filled(gates.length, 0);
    for (final gate in gates) {
      if (gate.inputs.isEmpty) continue;
      level[gate.id] = 1 + gate.inputs.map((i) => level[i]).reduce(math.max);
    }
    // La salida siempre ocupa la última columna, a la derecha de todo.
    level[circuit.output.id] = 0;
    level[circuit.output.id] = level.reduce(math.max) + 1;
    final columns = level[circuit.output.id] + 1;

    final byGate = <int, _Node>{};
    final waypoints = <(int, int), _Node>{};
    for (final gate in gates) {
      final node =
          _Node.gate(gate, level[gate.id])
            ..height = heightFor(gate)
            ..width = widthFor(gate);
      byGate[gate.id] = node;
      _nodes.add(node);
    }
    for (final gate in gates) {
      final target = byGate[gate.id]!;
      for (var pin = 0; pin < gate.inputs.length; pin++) {
        var from = byGate[gate.inputs[pin]]!;
        for (var c = from.column + 1; c < target.column; c++) {
          final key = (gate.inputs[pin], c);
          final existing = waypoints[key];
          if (existing != null) {
            from = existing;
            continue;
          }
          final waypoint =
              _Node.waypoint(gate.inputs[pin], c)
                ..height = 0
                ..width = gateWidth;
          waypoint.predecessors.add(from);
          _hops.add(_Hop(from, waypoint, -1));
          waypoints[key] = waypoint;
          _nodes.add(waypoint);
          from = waypoint;
        }
        target.predecessors.add(from);
        _hops.add(_Hop(from, target, pin));
      }
    }

    // Columnas: las entradas conservan su orden; el resto se ordena por el
    // promedio de altura de quien las alimenta para reducir cruces.
    final columnNodes = List.generate(
      columns,
      (c) => _nodes.where((n) => n.column == c).toList(),
    );
    double stack(List<_Node> nodes) {
      var y = 0.0;
      for (final node in nodes) {
        node.y = y;
        y += (node.isWaypoint ? 14 : node.height) + _gap;
      }
      return y - _gap;
    }

    stack(columnNodes[0]);
    for (var c = 1; c < columns; c++) {
      double center(_Node n) =>
          n.predecessors.isEmpty
              ? 0
              : n.predecessors
                      .map((p) => p.y + p.height / 2)
                      .reduce((a, b) => a + b) /
                  n.predecessors.length;
      columnNodes[c].sort((a, b) => center(a).compareTo(center(b)));
      final height = stack(columnNodes[c]);
      // Acerca la columna a la altura media de sus fuentes.
      final wanted =
          columnNodes[c].map(center).fold(0.0, (a, b) => a + b) /
          math.max(1, columnNodes[c].length);
      final shift = math.max(0.0, wanted - height / 2);
      for (final node in columnNodes[c]) {
        node.y += shift;
      }
    }

    // Pistas verticales: una por cada señal que cruza el canal.
    var x = _margin;
    double maxBottom = 0;
    for (var c = 0; c < columns; c++) {
      if (c > 0) {
        final sources = <_Node>[];
        for (final hop in _hops.where((h) => h.to.column == c)) {
          if (!sources.contains(hop.from)) sources.add(hop.from);
        }
        sources.sort((a, b) => a.y.compareTo(b.y));
        final channel = 28.0 + sources.length * 9;
        for (final hop in _hops.where((h) => h.to.column == c)) {
          hop.trackX = x + 14 + sources.indexOf(hop.from) * 9;
        }
        x += channel;
      }
      _columnX.add(x);
      final width = columnNodes[c].fold(0.0, (w, n) => math.max(w, n.width));
      x += width;
      for (final node in columnNodes[c]) {
        maxBottom = math.max(maxBottom, node.y + node.height);
      }
    }
    size = Size(x + _margin, maxBottom + _margin * 2 + 14);
  }

  Rect _rectOf(_Node node) => Rect.fromLTWH(
    _columnX[node.column],
    node.y + _margin,
    node.width,
    node.isWaypoint ? 0 : node.height,
  );

  Offset _outPoint(_Node node) {
    final rect = _rectOf(node);
    return node.isWaypoint
        ? Offset(rect.right, rect.top + 7)
        : Offset(rect.right, rect.center.dy);
  }

  Offset _inPoint(_Hop hop) {
    final rect = _rectOf(hop.to);
    if (hop.to.isWaypoint) return Offset(rect.left, rect.top + 7);
    return inputPin(
      hop.to.gate!.type,
      hop.to.gate!.inputs.length,
      rect,
      hop.pin,
    );
  }

  /// Punto donde llega el cable a la entrada [pin] de una compuerta de
  /// [count] entradas dibujada en [rect].
  static Offset inputPin(GateType type, int count, Rect rect, int pin) {
    final y = rect.top + rect.height * (pin + 1) / (count + 1);
    final inset = switch (type) {
      GateType.or ||
      GateType.nor ||
      GateType.xor ||
      GateType.xnor => _orBackInset(rect, y),
      _ => 0.0,
    };
    return Offset(rect.left + inset, y);
  }

  static double _orBackInset(Rect rect, double y) {
    final t = (y - rect.top) / rect.height;
    return 10 * math.sin(t * math.pi);
  }

  /// Esquina superior izquierda de cada compuerta en el dibujo, por id.
  Map<int, Offset> get gatePositions => {
    for (final node in _nodes)
      if (!node.isWaypoint) node.gate!.id: _rectOf(node).topLeft,
  };

  /// Rectángulos de los interruptores de entrada, para poder tocarlos.
  Map<String, Rect> get inputRects => {
    for (final node in _nodes)
      if (node.gate?.type == GateType.input) node.gate!.label: _rectOf(node),
  };
}

class CircuitPainter extends CustomPainter {
  CircuitPainter(this.layout, this.values, this.palette);

  final CircuitLayout layout;
  final CircuitPalette palette;

  /// Valor de cada compuerta por id.
  final List<bool> values;

  @override
  void paint(Canvas canvas, Size size) {
    final wire =
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..strokeCap = StrokeCap.round;
    final junctions = <Offset, bool>{};
    for (final hop in layout._hops) {
      final on = values[hop.from.source];
      wire.color = on ? palette.wireOn : palette.wireOff;
      final start = layout._outPoint(hop.from);
      final end = layout._inPoint(hop);
      final path =
          Path()
            ..moveTo(start.dx, start.dy)
            ..lineTo(hop.trackX, start.dy)
            ..lineTo(hop.trackX, end.dy)
            ..lineTo(end.dx, end.dy);
      canvas.drawPath(path, wire);
      final fanOut =
          layout._hops
              .where((h) => h.from == hop.from && h.to.column == hop.to.column)
              .length;
      if (fanOut > 1) junctions[Offset(hop.trackX, end.dy)] = on;
    }
    // Puntos de unión donde una señal se reparte.
    for (final entry in junctions.entries) {
      canvas.drawCircle(
        entry.key,
        3,
        Paint()..color = entry.value ? palette.wireOn : palette.wireOff,
      );
    }

    for (final node in layout._nodes) {
      if (node.isWaypoint) {
        final rect = layout._rectOf(node);
        wire.color = values[node.source] ? palette.wireOn : palette.wireOff;
        canvas.drawLine(
          Offset(rect.left, rect.top + 7),
          Offset(rect.right, rect.top + 7),
          wire,
        );
        continue;
      }
      drawGate(
        canvas,
        node.gate!,
        layout._rectOf(node),
        values[node.source],
        palette,
      );
    }
  }

  /// Dibuja una compuerta (o entrada, constante o salida) en [rect].
  static void drawGate(
    Canvas canvas,
    Gate gate,
    Rect rect,
    bool on,
    CircuitPalette palette,
  ) {
    final fill = Paint()..color = palette.gateFill;
    final stroke =
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.8
          ..color = palette.ink;

    switch (gate.type) {
      case GateType.input || GateType.constant:
        final box = RRect.fromRectAndRadius(rect, const Radius.circular(8));
        canvas.drawRRect(
          box,
          Paint()..color = on ? palette.inputOnFill : palette.inputOff,
        );
        canvas.drawRRect(
          box,
          stroke..color = on ? palette.wireOn : palette.wireOff,
        );
        _text(
          canvas,
          gate.type == GateType.input
              ? '${gate.label} = ${on ? 1 : 0}'
              : (gate.value ? '1' : '0'),
          rect.center,
          size: 13,
          weight: FontWeight.w700,
          color: on ? palette.wireOn : palette.ink,
        );
        return;
      case GateType.output:
        final center = rect.center;
        canvas.drawCircle(
          center,
          rect.height / 2,
          Paint()..color = on ? palette.wireOn : palette.inputOff,
        );
        if (on) {
          canvas.drawCircle(
            center,
            rect.height / 2 + 5,
            Paint()..color = palette.wireOn.withValues(alpha: 0.2),
          );
        }
        canvas.drawCircle(center, rect.height / 2, stroke..color = palette.ink);
        _text(
          canvas,
          gate.label.isEmpty ? 'f' : gate.label,
          center,
          size: 14,
          weight: FontWeight.w700,
          color: on ? palette.onLabel : palette.ink,
        );
        return;
      default:
        break;
    }

    final hasBubble = CircuitLayout._hasBubble(gate.type);
    final body = Rect.fromLTWH(
      rect.left,
      rect.top,
      rect.width - (hasBubble ? CircuitLayout.bubble : 0),
      rect.height,
    );
    final path = switch (gate.type) {
      GateType.not =>
        Path()
          ..moveTo(body.left, body.top)
          ..lineTo(body.right, body.center.dy)
          ..lineTo(body.left, body.bottom)
          ..close(),
      GateType.and || GateType.nand =>
        Path()
          ..moveTo(body.left, body.top)
          ..lineTo(body.right - body.height / 2, body.top)
          ..arcToPoint(
            Offset(body.right - body.height / 2, body.bottom),
            radius: Radius.circular(body.height / 2),
          )
          ..lineTo(body.left, body.bottom)
          ..close(),
      _ => _orPath(body),
    };
    canvas.drawPath(path, fill);
    canvas.drawPath(path, stroke);
    if (gate.type == GateType.xor || gate.type == GateType.xnor) {
      final back =
          Path()
            ..moveTo(body.left - 6, body.top)
            ..quadraticBezierTo(
              body.left + 14,
              body.center.dy,
              body.left - 6,
              body.bottom,
            );
      canvas.drawPath(back, stroke);
    }
    if (hasBubble) {
      final center = Offset(
        body.right + CircuitLayout.bubble / 2,
        body.center.dy,
      );
      canvas.drawCircle(center, CircuitLayout.bubble / 2, fill);
      canvas.drawCircle(center, CircuitLayout.bubble / 2, stroke);
    }
    _text(
      canvas,
      gate.type.name.toUpperCase(),
      Offset(body.center.dx, body.bottom + 8),
      size: 9,
      weight: FontWeight.w600,
      color: palette.muted,
    );
  }

  static Path _orPath(Rect body) =>
      Path()
        ..moveTo(body.left, body.top)
        ..quadraticBezierTo(
          body.left + body.width * 0.6,
          body.top,
          body.right,
          body.center.dy,
        )
        ..quadraticBezierTo(
          body.left + body.width * 0.6,
          body.bottom,
          body.left,
          body.bottom,
        )
        ..quadraticBezierTo(body.left + 20, body.center.dy, body.left, body.top)
        ..close();

  static void _text(
    Canvas canvas,
    String text,
    Offset center, {
    required double size,
    required FontWeight weight,
    required Color color,
  }) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(fontSize: size, fontWeight: weight, color: color),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    painter.paint(
      canvas,
      center - Offset(painter.width / 2, painter.height / 2),
    );
  }

  @override
  bool shouldRepaint(CircuitPainter old) =>
      old.layout != layout || old.values != values || old.palette != palette;
}

/// Lienzo con zoom: muestra el circuito completo al abrirse y deja alternar
/// entradas tocándolas.
class CircuitCanvas extends StatefulWidget {
  const CircuitCanvas({
    super.key,
    required this.layout,
    required this.values,
    required this.onToggle,
  });

  final CircuitLayout layout;
  final List<bool> values;
  final ValueChanged<String> onToggle;

  /// Alto del lienzo para que el circuito quepa a lo ancho de [width].
  static double heightFor(CircuitLayout layout, double width) {
    final scale = math.min(1.0, width / layout.size.width);
    return (layout.size.height * scale).clamp(160.0, 420.0);
  }

  @override
  State<CircuitCanvas> createState() => _CircuitCanvasState();
}

class _CircuitCanvasState extends State<CircuitCanvas> {
  final _transform = TransformationController();
  Size? _fittedFor;

  @override
  void dispose() {
    _transform.dispose();
    super.dispose();
  }

  void _fit(Size viewport) {
    if (_fittedFor == viewport) return;
    _fittedFor = viewport;
    final size = widget.layout.size;
    final scale = math.min(
      1.0,
      math.min(viewport.width / size.width, viewport.height / size.height),
    );
    final dx = (viewport.width - size.width * scale) / 2;
    final dy = (viewport.height - size.height * scale) / 2;
    _transform.value =
        Matrix4.identity()
          ..translateByDouble(dx, dy, 0, 1)
          ..scaleByDouble(scale, scale, 1, 1);
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        _fit(constraints.biggest);
        return InteractiveViewer(
          transformationController: _transform,
          constrained: false,
          minScale: 0.2,
          maxScale: 3,
          boundaryMargin: const EdgeInsets.all(200),
          child: GestureDetector(
            onTapUp: (details) {
              for (final entry in widget.layout.inputRects.entries) {
                if (entry.value.inflate(6).contains(details.localPosition)) {
                  widget.onToggle(entry.key);
                  return;
                }
              }
            },
            child: CustomPaint(
              size: widget.layout.size,
              painter: CircuitPainter(
                widget.layout,
                widget.values,
                CircuitPalette.of(Theme.of(context).colorScheme),
              ),
            ),
          ),
        );
      },
    );
  }
}
