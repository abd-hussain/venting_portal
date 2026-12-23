import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:venting_portal/presentation/widgets/private_identity_image.dart';
import 'package:venting_portal/theme/app_colors.dart';

/// Side-by-side selfie vs ID review with zoom, rotate, and keyboard shortcuts.
class IdentityDocViewer extends StatefulWidget {
  const IdentityDocViewer({
    required this.selfieUrl,
    required this.documentFrontUrl,
    required this.loadImage,
    this.documentBackUrl,
    this.onApprove,
    this.onReject,
    this.showDecisionShortcuts = true,
    super.key,
  });

  final IdentityImageLoader loadImage;
  final String selfieUrl;
  final String documentFrontUrl;
  final String? documentBackUrl;
  final VoidCallback? onApprove;
  final VoidCallback? onReject;
  final bool showDecisionShortcuts;

  static Future<void> show({
    required BuildContext context,
    required String selfieUrl,
    required String documentUrl,
    required IdentityImageLoader loadImage,
    String? documentBackUrl,
    VoidCallback? onApprove,
    VoidCallback? onReject,
  }) {
    return showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (context) => Dialog(
        insetPadding: const EdgeInsets.all(24),
        child: SizedBox(
          width: math.min(MediaQuery.sizeOf(context).width - 48, 1100),
          height: math.min(MediaQuery.sizeOf(context).height - 48, 720),
          child: IdentityDocViewer(
            selfieUrl: selfieUrl,
            documentFrontUrl: documentUrl,
            documentBackUrl: documentBackUrl,
            loadImage: loadImage,
            onApprove: onApprove == null
                ? null
                : () {
                    Navigator.of(context).pop();
                    onApprove();
                  },
            onReject: onReject == null
                ? null
                : () {
                    Navigator.of(context).pop();
                    onReject();
                  },
          ),
        ),
      ),
    );
  }

  @override
  State<IdentityDocViewer> createState() => _IdentityDocViewerState();
}

class _IdentityDocViewerState extends State<IdentityDocViewer> {
  double _zoom = 1;
  double _rotationTurns = 0;
  var _showBack = false;

  void _zoomIn() => setState(() => _zoom = (_zoom + 0.25).clamp(0.5, 4));
  void _zoomOut() => setState(() => _zoom = (_zoom - 0.25).clamp(0.5, 4));
  void _rotate() =>
      setState(() => _rotationTurns = (_rotationTurns + 0.25) % 1);
  void _reset() => setState(() {
    _zoom = 1;
    _rotationTurns = 0;
  });

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) {
      return KeyEventResult.ignored;
    }
    final key = event.logicalKey;
    if (key == LogicalKeyboardKey.equal ||
        key == LogicalKeyboardKey.numpadAdd) {
      _zoomIn();
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.minus ||
        key == LogicalKeyboardKey.numpadSubtract) {
      _zoomOut();
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.keyR) {
      _rotate();
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.keyB &&
        widget.documentBackUrl != null &&
        widget.documentBackUrl!.isNotEmpty) {
      setState(() => _showBack = !_showBack);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.digit0) {
      _reset();
      return KeyEventResult.handled;
    }
    if (widget.showDecisionShortcuts &&
        widget.onApprove != null &&
        key == LogicalKeyboardKey.keyA) {
      widget.onApprove!();
      return KeyEventResult.handled;
    }
    if (widget.showDecisionShortcuts &&
        widget.onReject != null &&
        key == LogicalKeyboardKey.keyX) {
      widget.onReject!();
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.escape) {
      Navigator.of(context).maybePop();
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final docUrl = _showBack && (widget.documentBackUrl?.isNotEmpty ?? false)
        ? widget.documentBackUrl!
        : widget.documentFrontUrl;

    return Focus(
      autofocus: true,
      onKeyEvent: _onKey,
      child: ColoredBox(
        color: AppColors.surface,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 8, 8),
              child: Row(
                children: [
                  Text(
                    'Identity review',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    'Shortcuts: +/- zoom · R rotate · B flip ID · 0 reset'
                    '${widget.onApprove != null ? ' · A approve' : ''}'
                    '${widget.onReject != null ? ' · X reject' : ''}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  IconButton(
                    tooltip: 'Close',
                    onPressed: () => Navigator.of(context).maybePop(),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  IconButton(
                    tooltip: 'Zoom out',
                    onPressed: _zoomOut,
                    icon: const Icon(Icons.zoom_out),
                  ),
                  Text('${(_zoom * 100).round()}%'),
                  IconButton(
                    tooltip: 'Zoom in',
                    onPressed: _zoomIn,
                    icon: const Icon(Icons.zoom_in),
                  ),
                  IconButton(
                    tooltip: 'Rotate',
                    onPressed: _rotate,
                    icon: const Icon(Icons.rotate_right),
                  ),
                  IconButton(
                    tooltip: 'Reset',
                    onPressed: _reset,
                    icon: const Icon(Icons.restart_alt),
                  ),
                  if (widget.documentBackUrl != null &&
                      widget.documentBackUrl!.isNotEmpty)
                    FilterChip(
                      label: Text(_showBack ? 'ID back' : 'ID front'),
                      selected: _showBack,
                      onSelected: (_) => setState(() => _showBack = !_showBack),
                    ),
                  if (widget.onApprove != null)
                    FilledButton.icon(
                      onPressed: widget.onApprove,
                      icon: const Icon(Icons.check),
                      label: const Text('Approve (A)'),
                    ),
                  if (widget.onReject != null)
                    FilledButton.icon(
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.error,
                      ),
                      onPressed: widget.onReject,
                      icon: const Icon(Icons.close),
                      label: const Text('Reject (X)'),
                    ),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final wide = constraints.maxWidth >= 720;
                    final panels = [
                      _DocPane(
                        label: 'Selfie',
                        url: widget.selfieUrl,
                        loadImage: widget.loadImage,
                        zoom: _zoom,
                        rotationTurns: _rotationTurns,
                      ),
                      _DocPane(
                        label: _showBack ? 'ID back' : 'ID front',
                        url: docUrl,
                        loadImage: widget.loadImage,
                        zoom: _zoom,
                        rotationTurns: _rotationTurns,
                      ),
                    ];
                    if (wide) {
                      return Row(
                        children: [
                          Expanded(child: panels[0]),
                          const SizedBox(width: 12),
                          Expanded(child: panels[1]),
                        ],
                      );
                    }
                    return Column(
                      children: [
                        Expanded(child: panels[0]),
                        const SizedBox(height: 12),
                        Expanded(child: panels[1]),
                      ],
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DocPane extends StatelessWidget {
  const _DocPane({
    required this.label,
    required this.url,
    required this.loadImage,
    required this.zoom,
    required this.rotationTurns,
  });

  final String label;
  final String url;
  final IdentityImageLoader loadImage;
  final double zoom;
  final double rotationTurns;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 8),
            child: Text(
              label,
              style: Theme.of(
                context,
              ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                bottom: Radius.circular(12),
              ),
              child: PrivateIdentityImage(
                path: url,
                loadImage: loadImage,
                wrapImage: (image) => InteractiveViewer(
                  minScale: 0.5,
                  maxScale: 5,
                  child: Center(
                    child: Transform.rotate(
                      angle: rotationTurns * 2 * math.pi,
                      child: Transform.scale(scale: zoom, child: image),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
