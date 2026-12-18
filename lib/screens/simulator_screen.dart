import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tablas_de_verdad_2025/class/circuit.dart';
import 'package:tablas_de_verdad_2025/class/simulator.dart';
import 'package:tablas_de_verdad_2025/l10n/app_localizations.dart';
import 'package:tablas_de_verdad_2025/utils/share_image.dart';
import 'package:tablas_de_verdad_2025/widget/circuit_view.dart';

/// Localized name of a part.
String simPartName(AppLocalizations t, GateType type) => switch (type) {
  GateType.input => t.simPartSwitch,
  GateType.output => t.simPartLed,
  GateType.constant => t.simPartConstant,
  _ => t.simPartGate(type.name.toUpperCase()),
};

/// Free simulator: place parts, wire them and try the circuit.
/// Ported from the sibling app BoolLab; the board is saved locally.
class SimulatorScreen extends StatefulWidget {
  const SimulatorScreen({super.key, this.circuit, this.positions = const {}});

  /// Generated circuit to load on open (replaces the saved board if the
  /// person confirms).
  final Circuit? circuit;
  final Map<int, Offset> positions;

  @override
  State<SimulatorScreen> createState() => _SimulatorScreenState();
}

class _SimulatorScreenState extends State<SimulatorScreen> {
  static const _storageKey = 'simulator.v1';
  static const _pinRadius = 16.0;

  final _board = SimBoard();
  Offset _offset = const Offset(24, 24);
  double _scale = 1;
  int? _pending;
  SimPart? _dragging;
  double _startScale = 1;
  Offset _startFocalWorld = Offset.zero;
  Size _viewport = Size.zero;
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    _restore();
  }

  Future<void> _restore() async {
    String? saved;
    try {
      saved = (await SharedPreferences.getInstance()).getString(_storageKey);
    } on Object {
      saved = null;
    }
    if (!mounted) return;
    final circuit = widget.circuit;
    if (saved != null) {
      try {
        _board.decode(saved);
      } on FormatException {
        _board.clear();
      }
    }
    if (circuit != null) {
      final replace =
          _board.parts.isEmpty ||
          (await showDialog<bool>(
                context: context,
                builder:
                    (context) => AlertDialog(
                      title: Text(
                        AppLocalizations.of(context)!.simReplaceTitle,
                      ),
                      content: Text(
                        AppLocalizations.of(context)!.simReplaceBody,
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context, false),
                          child: Text(AppLocalizations.of(context)!.simKeep),
                        ),
                        FilledButton(
                          onPressed: () => Navigator.pop(context, true),
                          child: Text(AppLocalizations.of(context)!.simReplace),
                        ),
                      ],
                    ),
              ) ??
              false);
      if (replace) {
        _board.load(circuit, widget.positions);
        _save();
      }
    }
    if (mounted) setState(() => _loaded = true);
  }

  Future<void> _save() async {
    try {
      await (await SharedPreferences.getInstance()).setString(
        _storageKey,
        _board.encode(),
      );
    } on Object {
      // Without storage the board keeps working in memory.
    }
  }

  void _changed() {
    setState(() {});
    _save();
  }

  // ---- Geometry ---------------------------------------------------------

  Offset _toWorld(Offset local) => (local - _offset) / _scale;

  static Rect rectOf(SimPart part) {
    final gate = part.asGate();
    return part.position &
        Size(CircuitLayout.widthFor(gate), CircuitLayout.heightFor(gate));
  }

  static Offset outputPin(SimPart part) {
    final rect = rectOf(part);
    return Offset(rect.right, rect.center.dy);
  }

  static Offset inputPinOf(SimPart part, int pin) =>
      CircuitLayout.inputPin(part.type, part.sources.length, rectOf(part), pin);

  ({SimPart part, int pin})? _inputAt(Offset world) {
    final radius = _pinRadius / math.max(_scale, 0.6);
    for (final part in _board.parts.reversed) {
      for (var pin = 0; pin < part.sources.length; pin++) {
        if ((inputPinOf(part, pin) - world).distance <= radius) {
          return (part: part, pin: pin);
        }
      }
    }
    return null;
  }

  SimPart? _outputAt(Offset world) {
    final radius = _pinRadius / math.max(_scale, 0.6);
    for (final part in _board.parts.reversed) {
      if (part.type == GateType.output) continue;
      if ((outputPin(part) - world).distance <= radius) return part;
    }
    return null;
  }

  SimPart? _partAt(Offset world) {
    for (final part in _board.parts.reversed) {
      if (rectOf(part).inflate(4).contains(world)) return part;
    }
    return null;
  }

  // ---- Gestures ----------------------------------------------------------

  void _onTap(Offset local) {
    final world = _toWorld(local);
    final pending = _pending == null ? null : _board.byId(_pending!);

    final input = _inputAt(world);
    if (input != null) {
      if (pending != null && pending.id != input.part.id) {
        _board.connect(pending, input.part, input.pin);
        _pending = null;
      } else if (input.part.sources[input.pin] != null) {
        input.part.sources[input.pin] = null;
      }
      _changed();
      return;
    }

    final output = _outputAt(world);
    if (output != null) {
      setState(() => _pending = _pending == output.id ? null : output.id);
      return;
    }

    final part = _partAt(world);
    if (part != null && pending != null && part.id != pending.id) {
      // Shortcut: tapping the body wires the first free input.
      final free = part.sources.indexOf(null);
      if (free >= 0) {
        _board.connect(pending, part, free);
        _pending = null;
        _changed();
        return;
      }
    }
    if (part != null && part.type == GateType.input) {
      part.on = !part.on;
      _changed();
      return;
    }
    if (_pending != null) setState(() => _pending = null);
  }

  void _onScaleStart(ScaleStartDetails details) {
    final world = _toWorld(details.localFocalPoint);
    _dragging = details.pointerCount == 1 ? _partAt(world) : null;
    _startScale = _scale;
    _startFocalWorld = world;
  }

  void _onScaleUpdate(ScaleUpdateDetails details) {
    setState(() {
      final dragging = _dragging;
      if (dragging != null) {
        dragging.position += details.focalPointDelta / _scale;
        return;
      }
      _scale = (_startScale * details.scale).clamp(0.4, 2.5);
      _offset = details.localFocalPoint - _startFocalWorld * _scale;
    });
  }

  void _onScaleEnd(ScaleEndDetails details) {
    if (_dragging != null) {
      _dragging = null;
      _save();
    }
  }

  Future<void> _onLongPress(Offset local) async {
    final part = _partAt(_toWorld(local));
    if (part == null) return;
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder:
          (context) => SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    simPartName(AppLocalizations.of(context)!, part.type),
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 16),
                  if (SimPart.canResize(part.type)) ...[
                    Text(AppLocalizations.of(context)!.simInputs),
                    const SizedBox(height: 8),
                    SegmentedButton<int>(
                      showSelectedIcon: false,
                      segments: const [
                        ButtonSegment(value: 2, label: Text('2')),
                        ButtonSegment(value: 3, label: Text('3')),
                        ButtonSegment(value: 4, label: Text('4')),
                      ],
                      selected: {part.sources.length},
                      onSelectionChanged: (selection) {
                        _board.setInputs(part, selection.single);
                        _changed();
                        Navigator.pop(context);
                      },
                    ),
                    const SizedBox(height: 16),
                  ],
                  OutlinedButton.icon(
                    onPressed: () {
                      for (var i = 0; i < part.sources.length; i++) {
                        part.sources[i] = null;
                      }
                      _changed();
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.link_off_rounded),
                    label: Text(
                      AppLocalizations.of(context)!.simRemoveConnections,
                    ),
                  ),
                  const SizedBox(height: 8),
                  FilledButton.icon(
                    style: FilledButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.error,
                      foregroundColor: Theme.of(context).colorScheme.onError,
                    ),
                    onPressed: () {
                      if (_pending == part.id) _pending = null;
                      _board.remove(part);
                      _changed();
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.delete_outline_rounded),
                    label: Text(AppLocalizations.of(context)!.simDeletePart),
                  ),
                ],
              ),
            ),
          ),
    );
  }

  void _addPart(GateType type) {
    // Place the part near the visible center, staggered so parts don't stack.
    final center = _toWorld(_viewport.center(Offset.zero));
    final jitter = (_board.parts.length % 5) * 14.0;
    _board.add(type, center - const Offset(28, 20) + Offset(jitter, jitter));
    _changed();
  }

  /// The board cropped to the area its parts use.
  Future<void> _share(AppLocalizations l, Map<int, bool> values) {
    final cs = Theme.of(context).colorScheme;
    var bounds = rectOf(_board.parts.first);
    for (final part in _board.parts) {
      bounds = bounds.expandToInclude(rectOf(part).inflate(10));
    }
    bounds = bounds.inflate(16);
    return ImageSharing.share(
      context,
      what: 'simulator',
      fileName: 'simulator.png',
      image:
          () => renderCard(
            colors: CardColors.of(cs),
            lines: [CardLine(l.simTitle, size: 13, muted: true)],
            contentSize: bounds.size,
            content:
                (canvas, size) => _BoardPainter(
                  board: _board,
                  values: values,
                  offset: -bounds.topLeft,
                  scale: 1,
                  pending: null,
                  palette: CircuitPalette.of(cs),
                  background: cs.surfaceContainerLow,
                  grid: cs.outlineVariant,
                  accent: cs.primary,
                ).paint(canvas, size),
            footer: l.appName,
          ),
    );
  }

  Future<void> _clear() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder:
          (context) => AlertDialog(
            title: Text(AppLocalizations.of(context)!.simClearTitle),
            content: Text(AppLocalizations.of(context)!.simClearBody),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text(AppLocalizations.of(context)!.cancel),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                child: Text(AppLocalizations.of(context)!.simClear),
              ),
            ],
          ),
    );
    if (confirmed ?? false) {
      _board.clear();
      _pending = null;
      _changed();
    }
  }

  @override
  Widget build(BuildContext context) {
    final values = _board.simulate();
    final l = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final palette = CircuitPalette.of(cs);
    return Scaffold(
      appBar: AppBar(
        title: Text(l.simTitle),
        actions: [
          IconButton(
            tooltip: l.shareImage,
            icon: const Icon(Icons.share_rounded),
            onPressed: _board.parts.isEmpty ? null : () => _share(l, values),
          ),
          IconButton(
            tooltip: l.simHowTo,
            icon: const Icon(Icons.help_outline_rounded),
            onPressed:
                () => showDialog<void>(
                  context: context,
                  builder:
                      (context) => AlertDialog(
                        title: Text(
                          AppLocalizations.of(context)!.simHowToTitle,
                        ),
                        content: Text(
                          AppLocalizations.of(context)!.simHowToBody,
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: Text(AppLocalizations.of(context)!.simGotIt),
                          ),
                        ],
                      ),
                ),
          ),
          IconButton(
            tooltip: l.simClearBoard,
            icon: const Icon(Icons.delete_sweep_outlined),
            onPressed: _board.parts.isEmpty ? null : _clear,
          ),
        ],
      ),
      body: Column(
        children: [
          if (_pending != null)
            Material(
              color: cs.primaryContainer,
              child: ListTile(
                dense: true,
                leading: Icon(Icons.cable_rounded, color: cs.primary),
                title: Text(l.simWireHint),
                trailing: TextButton(
                  onPressed: () => setState(() => _pending = null),
                  child: Text(AppLocalizations.of(context)!.cancel),
                ),
              ),
            ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                _viewport = constraints.biggest;
                return ClipRect(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTapUp: (d) => _onTap(d.localPosition),
                    onLongPressStart: (d) => _onLongPress(d.localPosition),
                    onScaleStart: _onScaleStart,
                    onScaleUpdate: _onScaleUpdate,
                    onScaleEnd: _onScaleEnd,
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: CustomPaint(
                            painter: _BoardPainter(
                              board: _board,
                              values: values,
                              offset: _offset,
                              scale: _scale,
                              pending: _pending,
                              palette: palette,
                              background: cs.surfaceContainerLow,
                              grid: cs.outlineVariant,
                              accent: cs.primary,
                            ),
                          ),
                        ),
                        if (_loaded && _board.parts.isEmpty)
                          Center(
                            child: Padding(
                              padding: const EdgeInsets.all(32),
                              child: Text(
                                l.simEmpty,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: cs.onSurfaceVariant,
                                  height: 1.5,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          _Palette(onAdd: _addPart),
        ],
      ),
    );
  }
}

class _Palette extends StatelessWidget {
  const _Palette({required this.onAdd});

  final ValueChanged<GateType> onAdd;

  static const _items = [
    (GateType.input, Icons.toggle_on_outlined),
    (GateType.output, Icons.lightbulb_outline_rounded),
    (GateType.not, null),
    (GateType.and, null),
    (GateType.or, null),
    (GateType.xor, null),
    (GateType.nand, null),
    (GateType.nor, null),
    (GateType.xnor, null),
  ];

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: Border(
          top: BorderSide(color: Theme.of(context).colorScheme.outlineVariant),
        ),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            itemCount: _items.length,
            separatorBuilder: (_, _) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final (type, icon) = _items[index];
              final label = switch (type) {
                GateType.input || GateType.output => simPartName(
                  AppLocalizations.of(context)!,
                  type,
                ),
                _ => type.name.toUpperCase(),
              };
              return ActionChip(
                avatar: icon == null ? null : Icon(icon, size: 18),
                label: Text(label),
                tooltip: AppLocalizations.of(context)!.simAddPart(label),
                onPressed: () => onAdd(type),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _BoardPainter extends CustomPainter {
  _BoardPainter({
    required this.board,
    required this.values,
    required this.offset,
    required this.scale,
    required this.pending,
    required this.palette,
    required this.background,
    required this.grid,
    required this.accent,
  });

  final SimBoard board;
  final Map<int, bool> values;
  final Offset offset;
  final double scale;
  final int? pending;
  final CircuitPalette palette;
  final Color background;
  final Color grid;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = background);

    // Dot grid, aligned with the world.
    final dot = Paint()..color = grid;
    const step = 24.0;
    final start = (-offset / scale);
    final firstX = (start.dx / step).floor() * step;
    final firstY = (start.dy / step).floor() * step;
    for (var x = firstX; x < start.dx + size.width / scale; x += step) {
      for (var y = firstY; y < start.dy + size.height / scale; y += step) {
        canvas.drawCircle(Offset(x, y) * scale + offset, 1.1, dot);
      }
    }

    canvas.save();
    canvas.translate(offset.dx, offset.dy);
    canvas.scale(scale);

    final wire =
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.2
          ..strokeCap = StrokeCap.round;
    for (final part in board.parts) {
      for (var pin = 0; pin < part.sources.length; pin++) {
        final source = part.sources[pin];
        if (source == null) continue;
        final from = board.byId(source);
        if (from == null) continue;
        final a = _SimulatorScreenState.outputPin(from);
        final b = _SimulatorScreenState.inputPinOf(part, pin);
        final bend = math.max(30.0, (b.dx - a.dx).abs() / 2);
        wire.color = values[source] == true ? palette.wireOn : palette.wireOff;
        canvas.drawPath(
          Path()
            ..moveTo(a.dx, a.dy)
            ..cubicTo(a.dx + bend, a.dy, b.dx - bend, b.dy, b.dx, b.dy),
          wire,
        );
      }
    }

    for (final part in board.parts) {
      final rect = _SimulatorScreenState.rectOf(part);
      if (part.id == pending) {
        canvas.drawRRect(
          RRect.fromRectAndRadius(rect.inflate(8), const Radius.circular(10)),
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2
            ..color = accent,
        );
      }
      CircuitPainter.drawGate(
        canvas,
        part.asGate(),
        rect,
        values[part.id] ?? false,
        palette,
      );
      // Pins: inputs on the left, output on the right.
      for (var pin = 0; pin < part.sources.length; pin++) {
        final point = _SimulatorScreenState.inputPinOf(part, pin);
        final free = part.sources[pin] == null;
        canvas.drawCircle(
          point,
          4,
          Paint()..color = free && pending != null ? accent : palette.gateFill,
        );
        canvas.drawCircle(
          point,
          4,
          Paint()
            ..style = PaintingStyle.stroke
            ..strokeWidth = 1.5
            ..color = free ? accent : palette.muted,
        );
      }
      if (part.type != GateType.output) {
        final point = _SimulatorScreenState.outputPin(part);
        canvas.drawCircle(
          point,
          4.5,
          Paint()
            ..color =
                part.id == pending
                    ? accent
                    : (values[part.id] ?? false)
                    ? palette.wireOn
                    : palette.muted,
        );
      }
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_BoardPainter old) => true;
}
