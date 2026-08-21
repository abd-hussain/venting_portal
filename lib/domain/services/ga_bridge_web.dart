// ignore_for_file: avoid_web_libraries_in_flutter, deprecated_member_use

import 'dart:html' as html;
import 'dart:js' as js;

bool _initialized = false;
String? _measurementId;

void initGtag(String measurementId) {
  final id = measurementId.trim();
  if (id.isEmpty || _initialized) {
    return;
  }
  _measurementId = id;
  _initialized = true;

  js.context.callMethod('eval', [
    '''
    window.dataLayer = window.dataLayer || [];
    window.gtag = window.gtag || function(){dataLayer.push(arguments);};
    ''',
  ]);

  final existing = html.document.querySelector(
    'script[data-venting-ga4="$id"]',
  );
  if (existing == null) {
    final script = html.ScriptElement()
      ..async = true
      ..src = 'https://www.googletagmanager.com/gtag/js?id=$id'
      ..setAttribute('data-venting-ga4', id);
    html.document.head?.append(script);
  }

  js.context.callMethod('eval', [
    '''
    gtag('js', new Date());
    gtag('config', '$id', { send_page_view: false });
    ''',
  ]);
}

void setGtagUserId(String? userId) {
  final id = _measurementId;
  if (!_initialized || id == null || id.isEmpty) {
    return;
  }
  if (userId == null || userId.isEmpty) {
    js.context.callMethod('eval', [
      "gtag('config', '$id', { user_id: undefined });",
    ]);
    return;
  }
  final escaped = userId.replaceAll(r'\', r'\\').replaceAll("'", r"\'");
  js.context.callMethod('eval', [
    "gtag('config', '$id', { user_id: '$escaped' });",
  ]);
}

void gtagEvent(String name, Map<String, Object> params) {
  if (!_initialized) {
    return;
  }
  final safeName = name.replaceAll(RegExp(r'[^a-zA-Z0-9_]'), '_');
  final entries = params.entries
      .map((e) {
        final key = e.key.replaceAll(RegExp(r'[^a-zA-Z0-9_]'), '_');
        final value = e.value;
        if (value is num || value is bool) {
          return "'$key': $value";
        }
        final text = value
            .toString()
            .replaceAll(r'\', r'\\')
            .replaceAll("'", r"\'");
        return "'$key': '$text'";
      })
      .join(', ');
  js.context.callMethod('eval', ["gtag('event', '$safeName', { $entries });"]);
}
