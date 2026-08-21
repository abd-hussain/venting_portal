import 'package:dio/dio.dart';
import 'package:venting_portal/domain/exceptions/portal_api_exception.dart';

/// Parses Venting `{ status, data }` / `{ status, error }` envelopes.
abstract final class ApiEnvelope {
  static dynamic rawData(Response<dynamic> response) {
    final body = response.data;
    if (body is! Map) {
      throw const PortalApiException(
        message: 'Unexpected response from server.',
        code: 'invalid_response',
      );
    }

    final map = Map<String, dynamic>.from(body);
    final status = map['status'] as String?;
    if (status == 'failed') {
      throw parseErrorMap(map, statusCode: response.statusCode);
    }

    return map['data'];
  }

  static Map<String, dynamic> requireData(Response<dynamic> response) {
    final data = rawData(response);
    if (data is Map<String, dynamic>) {
      return data;
    }
    if (data is Map) {
      return Map<String, dynamic>.from(data);
    }

    throw const PortalApiException(
      message: 'Unexpected response from server.',
      code: 'invalid_response',
    );
  }

  static List<Map<String, dynamic>> requireDataList(
    Response<dynamic> response,
  ) {
    final data = rawData(response);
    if (data is! List) {
      throw const PortalApiException(
        message: 'Unexpected response from server.',
        code: 'invalid_response',
      );
    }

    return data.map((item) {
      if (item is Map<String, dynamic>) {
        return item;
      }
      if (item is Map) {
        return Map<String, dynamic>.from(item);
      }
      throw const PortalApiException(
        message: 'Unexpected response from server.',
        code: 'invalid_response',
      );
    }).toList();
  }

  static PortalApiException fromDio(DioException error) {
    final response = error.response;
    final data = response?.data;

    if (data is Map) {
      return parseErrorMap(
        Map<String, dynamic>.from(data),
        statusCode: response?.statusCode,
      );
    }

    if (error.type == DioExceptionType.connectionTimeout ||
        error.type == DioExceptionType.receiveTimeout ||
        error.type == DioExceptionType.sendTimeout) {
      return const PortalApiException(
        message: 'Request timed out. Please try again.',
        code: 'timeout',
      );
    }

    if (error.type == DioExceptionType.connectionError) {
      return const PortalApiException(
        message: 'Unable to reach the server. Check your connection.',
        code: 'connection_error',
      );
    }

    return PortalApiException(
      message: error.message ?? 'Something went wrong.',
      code: 'dio_error',
      statusCode: response?.statusCode,
    );
  }

  static PortalApiException parseErrorMap(
    Map<String, dynamic> body, {
    int? statusCode,
  }) {
    final error = body['error'];
    if (error is Map) {
      final message = error['message']?.toString();
      final code = error['code']?.toString();
      final type = error['type']?.toString();
      return PortalApiException(
        message: (message != null && message.isNotEmpty)
            ? message
            : 'Request failed.',
        code: code ?? type ?? 'api_error',
        statusCode: statusCode,
      );
    }

    final detail = body['detail'];
    if (detail is List && detail.isNotEmpty) {
      final first = detail.first;
      if (first is Map && first['msg'] != null) {
        return PortalApiException(
          message: first['msg'].toString(),
          code: 'validation_error',
          statusCode: statusCode ?? 422,
        );
      }
    }

    return PortalApiException(
      message: 'Request failed.',
      code: 'api_error',
      statusCode: statusCode,
    );
  }
}
