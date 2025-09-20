import 'package:dio/dio.dart';

class ApiErrorHandler {
  static String getMessage(dynamic error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          return "Connection timed out. Please try again.";

        case DioExceptionType.badResponse:
          final statusCode = error.response?.statusCode;
          if (statusCode != null) {
            if (statusCode == 401) return "Unauthorized. Please log in again.";
            if (statusCode == 404) return "Resource not found.";
            if (statusCode == 500) return "Server error. Please try later.";
            if (statusCode == 400) return "Bad request. Please check your input.";
            if (statusCode == 403) return "Forbidden. Access denied.";
            if (statusCode == 429) return "Too many requests. Please try again later.";
            return "Received invalid status code: $statusCode";
          }
          return "Unexpected server response.";

        case DioExceptionType.cancel:
          return "Request was cancelled.";

        case DioExceptionType.unknown:
        default:
          return "No internet connection. Please check your network.";
      }
    }

    // Fallback for non-Dio errors
    return "Something went wrong. Please try again.";
  }
}
