import 'package:dio/dio.dart';
import 'package:news_app/core/utils/app_constants.dart';
import 'package:news_app/features/home/models/top_headlines_request.dart';
import 'package:news_app/features/home/models/top_headlines_response.dart';

class HomeApiServices {
  final dio = Dio();

  Future<TopHeadlinesResponse> getTopHeadlines(TopHeadlinesRequest body) async {
    dio.options.baseUrl = AppConstants.newApiKey ?? AppConstants.baseUrl;
    try {
      final response = await dio.get(
        AppConstants.headlinesEndpoint,
        queryParameters: body.toMap(),
        options: Options(
          headers: {"X-Api-Key": AppConstants.newApiKey ?? AppConstants.apiKey},
        ),
      );

      if (response.statusCode == 200) {
        return TopHeadlinesResponse.fromJson(response.data);
      } else {
        throw Exception(
          "Failed to load Top Headlines, status code: ${response.statusCode}",
        );
      }
    } catch (e) {
      rethrow;
    }
  }
}
