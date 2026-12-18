/// Share circuits, boards and Karnaugh maps as PNG images.
///
/// Ported from the sibling app BoolLab. Images are drawn with the current
/// theme's colors (what the person sees on screen) and carry the app name
/// as a footer.
library;

import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:share_plus/share_plus.dart';
import 'package:tablas_de_verdad_2025/l10n/app_localizations.dart';
import 'package:tablas_de_verdad_2025/utils/analytics.dart';

/// An image ready to share.
class ImagePayload {
  const ImagePayload({required this.png, required this.fileName, this.text});

  final Uint8List png;
  final String fileName;
  final String? text;
}

typedef ImageShareHandler = Future<void> Function(ImagePayload payload);

class ImageSharing {
  ImageSharing._();

  /// Replaced in tests so nothing reaches the platform.
  static ImageShareHandler handler = _platformShare;

  static Future<void> _platformShare(ImagePayload payload) async {
    await SharePlus.instance.share(
      ShareParams(
        text: payload.text,
        files: [XFile.fromData(payload.png, mimeType: 'image/png')],
        fileNameOverrides: [payload.fileName],
      ),
    );
  }

  /// Builds the image and shares it; on failure shows a snackbar instead of
  /// throwing. [what] names the event for analytics (`share_image_<what>`).
  static Future<void> share(
    BuildContext context, {
    required Future<Uint8List> Function() image,
    required String fileName,
    required String what,
    String? text,
  }) async {
    final messenger = ScaffoldMessenger.of(context);
    final t = AppLocalizations.of(context)!;
    try {
      final png = await image();
      Analytics.instance.logEvent('share_image_$what');
      await handler(ImagePayload(png: png, fileName: fileName, text: text));
    } on Object catch (error) {
      debugPrint('Image share failed: $error');
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(t.shareImageError)));
    }
  }
}

/// A line of text on a [renderCard] image.
class CardLine {
  const CardLine(
    this.text, {
    this.size = 15,
    this.bold = false,
    this.muted = false,
    this.gap = 6,
  });

  final String text;
  final double size;
  final bool bold;
  final bool muted;

  /// Space before the line.
  final double gap;
}

/// Colors of a [renderCard] image.
class CardColors {
  const CardColors({
    required this.background,
    required this.ink,
    required this.muted,
  });

  factory CardColors.of(ColorScheme scheme) => CardColors(
    background: scheme.surface,
    ink: scheme.onSurface,
    muted: scheme.onSurfaceVariant,
  );

  final Color background;
  final Color ink;
  final Color muted;
}

const _padding = 28.0;

TextPainter _layoutText(CardLine line, double maxWidth, CardColors colors) =>
    TextPainter(
      text: TextSpan(
        text: line.text,
        style: TextStyle(
          fontSize: line.size,
          height: 1.4,
          fontWeight: line.bold ? FontWeight.w700 : FontWeight.w400,
          // Covers ¬ ∧ ∨ ⊕ in every locale, like the circuit tab.
          fontFamily: 'DejaVuSans',
          color: line.muted ? colors.muted : colors.ink,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: maxWidth);

/// Image with text lines, optional content drawn by [content], and a footer.
Future<Uint8List> renderCard({
  required List<CardLine> lines,
  required String footer,
  required CardColors colors,
  Size contentSize = Size.zero,
  void Function(Canvas canvas, Size size)? content,
  double width = 420,
  double pixelRatio = 3,
}) async {
  final innerWidth = math.max(width, contentSize.width);
  final texts = [
    for (final line in lines) _layoutText(line, innerWidth, colors),
  ];
  final footerText = _layoutText(
    CardLine(footer, size: 12, muted: true),
    innerWidth,
    colors,
  );
  var height = _padding;
  for (var i = 0; i < texts.length; i++) {
    height += (i == 0 ? 0 : lines[i].gap) + texts[i].height;
  }
  if (content != null) height += 16 + contentSize.height;
  height += 20 + footerText.height + _padding;
  final size = Size(innerWidth + _padding * 2, height);

  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder)..scale(pixelRatio);
  canvas.drawRect(Offset.zero & size, Paint()..color = colors.background);
  var y = _padding;
  for (var i = 0; i < texts.length; i++) {
    y += i == 0 ? 0 : lines[i].gap;
    texts[i].paint(canvas, Offset(_padding, y));
    y += texts[i].height;
  }
  if (content != null) {
    y += 16;
    canvas.save();
    // Center narrower content.
    canvas.translate(_padding + (innerWidth - contentSize.width) / 2, y);
    content(canvas, contentSize);
    canvas.restore();
    y += contentSize.height;
  }
  y += 20;
  footerText.paint(canvas, Offset(_padding, y));

  final image = await recorder.endRecording().toImage(
    (size.width * pixelRatio).ceil(),
    (size.height * pixelRatio).ceil(),
  );
  final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
  image.dispose();
  return bytes!.buffer.asUint8List();
}

/// PNG of a widget wrapped in a [RepaintBoundary] with [key].
Future<Uint8List> captureBoundary(
  GlobalKey key, {
  double pixelRatio = 3,
}) async {
  final boundary =
      key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  final image = await boundary.toImage(pixelRatio: pixelRatio);
  final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
  image.dispose();
  return bytes!.buffer.asUint8List();
}
