import 'package:fpdart/fpdart.dart';
import 'package:venting_portal/domain/entities/admin_notification.dart';
import 'package:venting_portal/domain/entities/paginated_result.dart';
import 'package:venting_portal/domain/enums/notification_enums.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';

abstract interface class NotificationsRepository {
  TaskEither<PortalApiException, PaginatedResult<AdminNotification>>
  listNotifications({int page = 1, int pageSize = 20});

  TaskEither<PortalApiException, BroadcastResult> broadcast({
    required String title,
    required String body,
    required BroadcastAudience audience,
    List<String>? userIds,
  });

  TaskEither<PortalApiException, AdminNotification> sendToUser({
    required String userId,
    required String title,
    required String body,
  });
}
