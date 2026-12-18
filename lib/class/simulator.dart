/// Free-form circuit simulator: parts placed by hand, wired and simulated.
///
/// No widget imports (only `dart:ui` for [Offset]) so it can be unit-tested.
/// Ported from the sibling app BoolLab.
library;

import 'dart:convert';
import 'dart:ui';

import 'package:tablas_de_verdad_2025/class/circuit.dart';

/// A part placed on the board.
class SimPart {
  SimPart({
    required this.id,
    required this.type,
    required this.position,
    required int inputs,
    this.label = '',
    this.on = false,
  }) : sources = List<int?>.filled(inputs, null);

  final int id;

  /// [GateType.input] is a switch and [GateType.output] an LED.
  final GateType type;
  Offset position;
  String label;

  /// Switch state.
  bool on;

  /// Part wired to each input, or null when the input is free.
  List<int?> sources;

  static int defaultInputs(GateType type) => switch (type) {
    GateType.input || GateType.constant => 0,
    GateType.not || GateType.output => 1,
    _ => 2,
  };

  static bool canResize(GateType type) => switch (type) {
    GateType.and ||
    GateType.or ||
    GateType.xor ||
    GateType.nand ||
    GateType.nor ||
    GateType.xnor => true,
    _ => false,
  };

  /// Seen as a [Gate] to reuse the circuit drawing.
  Gate asGate() =>
      Gate(id, type, [for (final _ in sources) 0], label: label, value: on);

  Map<String, Object?> toJson() => {
    'id': id,
    't': type.name,
    'x': position.dx,
    'y': position.dy,
    'l': label,
    'on': on,
    's': sources,
  };

  static SimPart? fromJson(Object? json) {
    if (json is! Map) return null;
    final type = GateType.values.where((t) => t.name == json['t']).firstOrNull;
    final id = json['id'];
    final x = json['x'];
    final y = json['y'];
    final sources = json['s'];
    if (type == null || id is! int || x is! num || y is! num) return null;
    if (sources is! List) return null;
    return SimPart(
      id: id,
      type: type,
      position: Offset(x.toDouble(), y.toDouble()),
      inputs: sources.length,
      label: json['l'] is String ? json['l'] as String : '',
      on: json['on'] == true,
    )..sources = [for (final s in sources) s is int ? s : null];
  }
}

/// Editable circuit: free parts wired by hand.
class SimBoard {
  final parts = <SimPart>[];
  int _nextId = 0;

  SimPart? byId(int id) => parts.where((p) => p.id == id).firstOrNull;

  SimPart add(GateType type, Offset position) {
    final part = SimPart(
      id: _nextId++,
      type: type,
      position: position,
      inputs: SimPart.defaultInputs(type),
      label: switch (type) {
        // Same letters the calculator uses for propositions.
        GateType.input => _nextLabel('pqrstuvwabcdeijklmnoxyz', type),
        GateType.output => _nextLabel('fghk', type),
        _ => '',
      },
    );
    parts.add(part);
    return part;
  }

  String _nextLabel(String letters, GateType type) {
    final used = {
      for (final p in parts)
        if (p.type == type) p.label,
    };
    for (final letter in letters.split('')) {
      if (!used.contains(letter)) return letter;
    }
    return '?';
  }

  void remove(SimPart part) {
    parts.remove(part);
    for (final other in parts) {
      for (var i = 0; i < other.sources.length; i++) {
        if (other.sources[i] == part.id) other.sources[i] = null;
      }
    }
  }

  /// Wires the output of [from] to input [pin] of [to]. An LED has no output.
  void connect(SimPart from, SimPart to, int pin) {
    if (from.type == GateType.output) return;
    to.sources[pin] = from.id;
  }

  void setInputs(SimPart part, int count) {
    part.sources = [
      for (var i = 0; i < count; i++)
        i < part.sources.length ? part.sources[i] : null,
    ];
  }

  void clear() {
    parts.clear();
    _nextId = 0;
  }

  /// Output value of every part. Free inputs read 0. With feedback loops it
  /// iterates until stable (or a bounded number of passes).
  Map<int, bool> simulate() {
    final values = {for (final p in parts) p.id: false};
    for (var pass = 0; pass < parts.length + 2; pass++) {
      var changed = false;
      for (final part in parts) {
        final ins = [
          for (final s in part.sources) s == null ? false : values[s] ?? false,
        ];
        final next = switch (part.type) {
          GateType.input => part.on,
          GateType.constant => part.on,
          GateType.output => ins.single,
          GateType.not => !ins.single,
          GateType.and => ins.every((v) => v),
          GateType.or => ins.any((v) => v),
          GateType.xor => ins.fold(false, (a, v) => a != v),
          GateType.nand => !ins.every((v) => v),
          GateType.nor => !ins.any((v) => v),
          GateType.xnor => !ins.fold(false, (a, v) => a != v),
        };
        if (values[part.id] != next) {
          values[part.id] = next;
          changed = true;
        }
      }
      if (!changed) break;
    }
    return values;
  }

  /// Copies a generated circuit, keeping the positions of its drawing.
  void load(Circuit circuit, Map<int, Offset> positions) {
    clear();
    final ids = <int, int>{};
    for (final gate in circuit.gates) {
      final part = SimPart(
        id: _nextId++,
        type: gate.type,
        position: positions[gate.id] ?? Offset.zero,
        inputs: gate.inputs.length,
        label: gate.type == GateType.output ? 'f' : gate.label,
        on: gate.value,
      );
      ids[gate.id] = part.id;
      parts.add(part);
    }
    for (final gate in circuit.gates) {
      final part = byId(ids[gate.id]!)!;
      for (var i = 0; i < gate.inputs.length; i++) {
        part.sources[i] = ids[gate.inputs[i]];
      }
    }
  }

  String encode() => jsonEncode([for (final p in parts) p.toJson()]);

  void decode(String raw) {
    final decoded = jsonDecode(raw);
    if (decoded is! List) return;
    clear();
    parts.addAll(decoded.map(SimPart.fromJson).nonNulls);
    _nextId = parts.fold(0, (m, p) => p.id >= m ? p.id + 1 : m);
    final ids = {for (final p in parts) p.id};
    for (final part in parts) {
      for (var i = 0; i < part.sources.length; i++) {
        if (!ids.contains(part.sources[i])) part.sources[i] = null;
      }
    }
  }
}
