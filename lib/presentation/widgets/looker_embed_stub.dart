import 'package:flutter/material.dart';

/// Non-web stub — show nothing interactive.
class LookerIFrame extends StatelessWidget {
  const LookerIFrame({required this.url, super.key});

  final String url;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SelectableText(
        url,
        style: const TextStyle(fontFamily: 'monospace'),
      ),
    );
  }
}
