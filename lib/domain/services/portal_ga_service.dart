import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:venting_portal/di/di_container.dart';
import 'package:venting_portal/domain/repositories/analytics_repository.dart';
import 'package:venting_portal/domain/services/ga_bridge_stub.dart'
    if (dart.library.html) 'package:venting_portal/domain/services/ga_bridge_web.dart'
    as ga_bridge;
import 'package:venting_portal/domain/services/session_service.dart';

/// Portal GA4 helper (CMS §9): load measurement ID via A97, page views, key events.
class PortalGaService {
  PortalGaService();

  bool _ready = false;
  String? _measurementId;
  Future<void>? _initFuture;

  bool get isReady => _ready && (_measurementId?.isNotEmpty ?? false);

  Future<void> ensureInitialized() {
    if (_ready) {
      return Future.value();
    }
    return _initFuture ??= _initialize().whenComplete(() {
      if (!_ready) {
        _initFuture = null;
      }
    });
  }

  Future<void> _initialize() async {
    try {
      if (!diContainer.isRegistered<AnalyticsRepository>()) {
        return;
      }
      final session = diContainer<SessionService>();
      if (!session.isAuthenticated) {
        return;
      }

      final result = await diContainer<AnalyticsRepository>()
          .getGaEmbedConfig()
          .run();
      final config = result.fold((_) => null, (value) => value);
      final id = config?.measurementId.trim() ?? '';
      if (id.isEmpty) {
        return;
      }

      ga_bridge.initGtag(id);
      _measurementId = id;
      _ready = true;

      final userId = session.user?.id;
      if (userId != null && userId.isNotEmpty) {
        ga_bridge.setGtagUserId(_hashUserId(userId));
      }
    } catch (_) {
      // Analytics must never break the portal.
    }
  }

  void logPageView(String path) {
    if (!isReady) {
      return;
    }
    ga_bridge.gtagEvent('page_view', {
      'page_path': path,
      'page_location': path,
      'page_title': path,
    });
  }

  void logEvent(String name, [Map<String, Object>? params]) {
    if (!isReady) {
      return;
    }
    ga_bridge.gtagEvent(name, params ?? const {});
  }

  void logAdminLogin({required List<String> roles}) {
    logEvent('admin_login', {'role': roles.isEmpty ? 'unknown' : roles.first});
  }

  void logReviewApprove({required String listenerId}) {
    logEvent('review_approve', {'listener_id': listenerId});
  }

  void logReviewReject({required String listenerId}) {
    logEvent('review_reject', {'listener_id': listenerId});
  }

  void logPayoutDecide({required String status, required double amount}) {
    logEvent('payout_decide', {
      'status': status,
      'amount_bucket': _amountBucket(amount),
    });
  }

  void logUserModerate({required String action}) {
    logEvent('user_moderate', {'action': action});
  }

  void logConfigUpdate({required String key}) {
    logEvent('config_update', {'key': key});
  }

  void logBroadcastSent({required int audienceSize}) {
    logEvent('broadcast_sent', {
      'audience_size_bucket': _countBucket(audienceSize),
    });
  }

  void clearUser() {
    if (isReady) {
      ga_bridge.setGtagUserId(null);
    }
  }

  void syncCurrentUser() {
    if (!isReady) {
      return;
    }
    final userId = diContainer<SessionService>().user?.id;
    if (userId == null || userId.isEmpty) {
      ga_bridge.setGtagUserId(null);
      return;
    }
    ga_bridge.setGtagUserId(_hashUserId(userId));
  }

  String _hashUserId(String userId) {
    return sha256.convert(utf8.encode(userId)).toString();
  }

  String _amountBucket(double amount) {
    if (amount < 25) return '0_25';
    if (amount < 100) return '25_100';
    if (amount < 500) return '100_500';
    return '500_plus';
  }

  String _countBucket(int count) {
    if (count <= 1) return '1';
    if (count <= 10) return '2_10';
    if (count <= 100) return '11_100';
    if (count <= 1000) return '101_1000';
    return '1000_plus';
  }
}
