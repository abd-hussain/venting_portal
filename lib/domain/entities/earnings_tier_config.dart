import 'package:venting_portal/domain/enums/reward_enums.dart';

/// Listener earnings / session price tier from admin config.
class EarningsTierConfig {
  const EarningsTierConfig({
    required this.id,
    required this.ratePerMinute,
    this.listenerCount = 0,
    this.label,
  });

  final String id;
  final double ratePerMinute;
  final int listenerCount;
  final String? label;

  String get displayLabel {
    final explicit = label?.trim();
    if (explicit != null && explicit.isNotEmpty) {
      return explicit;
    }
    return EarningsTier.fromApi(id)?.label ?? _titleCaseId(id);
  }

  Map<String, dynamic> toJson() => {
    'rate_per_minute': ratePerMinute,
    if (label != null && label!.trim().isNotEmpty) 'label': label!.trim(),
  };

  EarningsTierConfig copyWith({
    String? id,
    double? ratePerMinute,
    int? listenerCount,
    String? label,
  }) {
    return EarningsTierConfig(
      id: id ?? this.id,
      ratePerMinute: ratePerMinute ?? this.ratePerMinute,
      listenerCount: listenerCount ?? this.listenerCount,
      label: label ?? this.label,
    );
  }

  static List<EarningsTierConfig> listFromResponse(Object? data) {
    if (data == null) {
      return const [];
    }

    Map<String, dynamic> tiersMap;
    if (data is Map<String, dynamic>) {
      final nested = data['tiers'];
      if (nested is Map) {
        tiersMap = Map<String, dynamic>.from(nested);
      } else {
        tiersMap = data;
      }
    } else if (data is Map) {
      final map = Map<String, dynamic>.from(data);
      final nested = map['tiers'];
      tiersMap = nested is Map ? Map<String, dynamic>.from(nested) : map;
    } else {
      return const [];
    }

    return tiersMap.entries
        .map((entry) => fromEntry(entry.key, entry.value))
        .toList()
      ..sort(_compareTierOrder);
  }

  static EarningsTierConfig fromEntry(String id, Object? value) {
    if (value is! Map) {
      return EarningsTierConfig(id: id, ratePerMinute: 0);
    }
    final map = Map<String, dynamic>.from(value);
    return EarningsTierConfig(
      id: id,
      ratePerMinute: (map['rate_per_minute'] as num?)?.toDouble() ?? 0,
      listenerCount: (map['listener_count'] as num?)?.toInt() ?? 0,
      label: map['label'] as String?,
    );
  }

  static Map<String, dynamic> mapFromList(List<EarningsTierConfig> tiers) {
    return {for (final tier in tiers) tier.id: tier.toJson()};
  }

  static int _compareTierOrder(EarningsTierConfig a, EarningsTierConfig b) {
    final aKnown = EarningsTier.fromApi(a.id);
    final bKnown = EarningsTier.fromApi(b.id);
    if (aKnown != null && bKnown != null) {
      return aKnown.index.compareTo(bKnown.index);
    }
    if (aKnown != null) {
      return -1;
    }
    if (bKnown != null) {
      return 1;
    }
    return a.id.compareTo(b.id);
  }

  static String _titleCaseId(String id) {
    return id
        .split(RegExp(r'[_\s-]+'))
        .where((part) => part.isNotEmpty)
        .map(
          (part) =>
              '${part[0].toUpperCase()}${part.substring(1).toLowerCase()}',
        )
        .join(' ');
  }
}
