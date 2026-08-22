import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:venting_portal/domain/entities/payout.dart';

String payoutsToCsv(List<Payout> payouts) {
  final buffer = StringBuffer()
    ..writeln(
      'id,listener_id,amount,status,method,requested_at,processed_at,reference,failure_reason',
    );
  for (final p in payouts) {
    buffer.writeln(
      [
        p.id,
        p.listenerId,
        p.amount,
        p.status,
        p.methodLabel,
        p.requestedAt.toUtc().toIso8601String(),
        p.processedAt?.toUtc().toIso8601String() ?? '',
        p.reference ?? '',
        p.failureReason ?? '',
      ].map(_csvEscape).join(','),
    );
  }
  return buffer.toString();
}

String _csvEscape(String value) {
  if (value.contains(',') || value.contains('"') || value.contains('\n')) {
    return '"${value.replaceAll('"', '""')}"';
  }
  return value;
}

Future<void> copyPayoutsCsv(List<Payout> payouts) async {
  await Clipboard.setData(ClipboardData(text: payoutsToCsv(payouts)));
}

/// UTF-8 BOM helps Excel open CSV correctly.
List<int> payoutsCsvBytes(List<Payout> payouts) {
  return utf8.encode('\uFEFF${payoutsToCsv(payouts)}');
}
