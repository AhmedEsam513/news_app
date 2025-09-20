import 'package:dio/dio.dart';
import 'package:news_app/core/utils/app_constants.dart';
import 'package:news_app/features/search/models/everything_request.dart';
import 'package:news_app/features/search/models/everything_response.dart';

class SearchApiServices {
  final dio = Dio();

  Future<EverythingResponse> getEverything(
    EverythingRequest requestBody,
  ) async {
    dio.options.baseUrl = AppConstants.baseUrl;
    try {
      final response = await dio.get(
        AppConstants.everythingEndpoint,
        queryParameters: requestBody.toJson(),
        options: Options(
          headers: {"X-Api-Key": AppConstants.newApiKey ?? AppConstants.apiKey},
        ),
      );
      if (response.statusCode == 200) {
        return EverythingResponse.fromJson(response.data);
      } else {
        throw Exception(
          "Failed to search, status code: ${response.statusCode},"
          "\nstatus message: ${response.statusMessage}",
        );
      }
    } catch (e) {
      rethrow;
    }
  }
}
