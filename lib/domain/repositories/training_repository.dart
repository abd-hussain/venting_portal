import 'package:fpdart/fpdart.dart';
import 'package:venting_portal/domain/entities/listener_training.dart';
import 'package:venting_portal/domain/entities/training_module.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';

abstract interface class TrainingRepository {
  TaskEither<PortalApiException, List<TrainingModule>> listModules();

  TaskEither<PortalApiException, List<TrainingModule>> upsertModule({
    required String id,
    required String titleKey,
    required String contentUrl,
    required int sortOrder,
    required bool isActive,
  });

  TaskEither<PortalApiException, ListenerTraining> getListenerTraining(
    String listenerId,
  );

  TaskEither<PortalApiException, ListenerTraining> forceComplete({
    required String listenerId,
    required String moduleId,
  });
}
