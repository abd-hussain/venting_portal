class PortalApiException implements Exception {
  const PortalApiException({required this.message, this.code, this.statusCode});

  final String message;
  final String? code;
  final int? statusCode;

  @override
  String toString() => 'PortalApiException($code): $message';
}
