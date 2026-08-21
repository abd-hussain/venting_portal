import 'package:fpdart/fpdart.dart';
import 'package:venting_portal/domain/entities/paginated_result.dart';
import 'package:venting_portal/domain/entities/portal_user.dart';
import 'package:venting_portal/domain/enums/user_enums.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';

abstract interface class UsersRepository {
  TaskEither<PortalApiException, PaginatedResult<PortalUser>> listUsers({
    PortalUserRole? role,
    bool? isActive,
    String? query,
    int page = 1,
    int pageSize = 20,
  });

  TaskEither<PortalApiException, UserDossier> getUser(String userId);

  TaskEither<PortalApiException, PortalUser> updateUser({
    required String userId,
    String? email,
    bool? isActive,
    bool? registrationComplete,
  });

  TaskEither<PortalApiException, UserActionResult> suspendUser({
    required String userId,
    required String reason,
    DateTime? suspendedUntil,
  });

  TaskEither<PortalApiException, UserActionResult> unsuspendUser({
    required String userId,
    required String reason,
  });

  TaskEither<PortalApiException, UserActionResult> banUser({
    required String userId,
    required String reason,
  });

  TaskEither<PortalApiException, UserActionResult> forceLogout({
    required String userId,
    required String reason,
  });

  TaskEither<PortalApiException, PaginatedResult<VentorSummary>> listVentors({
    String? query,
    int page = 1,
    int pageSize = 20,
  });

  TaskEither<PortalApiException, VentorDetail> getVentor(String ventorId);

  TaskEither<PortalApiException, PaginatedResult<ListenerSummary>>
  listListeners({
    ListenerProfileStatus? profileStatus,
    int page = 1,
    int pageSize = 20,
  });

  TaskEither<PortalApiException, PaginatedResult<AdminNote>> listNotes({
    required String entityType,
    required String entityId,
    int page = 1,
  });

  TaskEither<PortalApiException, AdminNote> createNote({
    required String entityType,
    required String entityId,
    required String body,
  });

  TaskEither<PortalApiException, AdminNote> updateNote({
    required String noteId,
    required String body,
  });
}
