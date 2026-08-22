// ignore_for_file: avoid_web_libraries_in_flutter, deprecated_member_use

import 'dart:html' as html;
import 'dart:ui_web' as ui_web;

import 'package:flutter/widgets.dart';

class LookerIFrame extends StatefulWidget {
  const LookerIFrame({required this.url, super.key});

  final String url;

  @override
  State<LookerIFrame> createState() => _LookerIFrameState();
}

class _LookerIFrameState extends State<LookerIFrame> {
  static final Set<String> _registered = <String>{};
  late final String _viewType;

  @override
  void initState() {
    super.initState();
    _viewType = 'looker-embed-${widget.url.hashCode}';
    if (!_registered.contains(_viewType)) {
      ui_web.platformViewRegistry.registerViewFactory(_viewType, (int viewId) {
        return html.IFrameElement()
          ..src = widget.url
          ..style.border = 'none'
          ..style.width = '100%'
          ..style.height = '100%'
          ..allow = 'fullscreen';
      });
      _registered.add(_viewType);
    }
  }

  @override
  Widget build(BuildContext context) {
    return HtmlElementView(viewType: _viewType);
  }
}
