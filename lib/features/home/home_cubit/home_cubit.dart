import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/models/article_model.dart';
import 'package:news_app/core/utils/api_error_handling.dart';
import 'package:news_app/core/utils/app_constants.dart';
import 'package:news_app/features/home/models/top_headlines_request.dart';
import 'package:news_app/features/home/services/home_api_services.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());

  final _homeApiServices = HomeApiServices();

  /// Get Top Headlines
  void getTopHeadlines() async {
    // Emit the loading state
    emit(TopHeadlinesLoading());

    // Create a request body with the desired parameters
    final requestBody = TopHeadlinesRequest(
      category: "general",
      pageSize: 15,
      page: 1,
    );

    // Make the API call and handle the response
    try {
      final response = await _homeApiServices.getTopHeadlines(requestBody);

      final topHeadlinesArticles = response.articles;

      // Emit the loaded state with the fetched articles or an empty list if null
      emit(TopHeadlinesLoaded(articles: topHeadlinesArticles ?? []));
    } catch (e) {
      // Get the appropriate error message
      final message = ApiErrorHandler.getMessage(e);

      // Emit the error state with the error message
      emit(TopHeadlinesError(message));
    }
  }

  /// Get Latest News
  void getLatestNews() async {
    // Emit the loading state
    emit(LatestNewsLoading());

    // Create a request body with the desired parameters
    final requestBody = TopHeadlinesRequest(
      category: "general",
      pageSize: 15,
      page: 2,
    );

    // Make the API call and handle the response
    try {
      final response = await _homeApiServices.getTopHeadlines(requestBody);

      final latestArticles = response.articles;

      // Emit the loaded state with the fetched articles or an empty list if null
      emit(LatestNewsLoaded(articles: latestArticles ?? []));
    } catch (e) {
      // Get the appropriate error message
      final message = ApiErrorHandler.getMessage(e);

      // Emit the error state with the error message
      emit(LatestNewsError(message));
    }
  }

  /// Get Articles
  void getArticles() async {
    // Emit the loading state
    emit(ArticlesPageLoading());

    // Create a request body with the desired parameters
    final requestBody = TopHeadlinesRequest(
      category: Category.general.name,
      pageSize: 40,
    );

    // Make the API call and handle the response
    try {
      final response = await _homeApiServices.getTopHeadlines(requestBody);

      final articles = response.articles;

      // Emit the loaded state with the fetched articles or an empty list if null
      emit(ArticlesPageLoaded(articles: articles ?? []));
    } catch (e) {
      // Get the appropriate error message
      final message = ApiErrorHandler.getMessage(e);

      // Emit the error state with the error message
      emit(ArticlesPageError(message));
    }
  }

  /// Filter Articles by Category
  void filterByCategory(String category) async {
    // Emit the CategorySelected state
    emit(CategorySelected(category));

    // Emit the loading state
    emit(ArticlesPageLoading());

    // Create a request body with the desired parameters
    final requestBody = TopHeadlinesRequest(category: category, pageSize: 40);

    // Make the API call and handle the response
    try {
      final response = await _homeApiServices.getTopHeadlines(requestBody);

      final filteredArticles = response.articles;

      // Emit the loaded state with the filtered articles or an empty list if null
      emit(
        ArticlesPageLoaded(
          articles: filteredArticles ?? [],
          category: category,
        ),
      );
    } catch (e) {
      // Get the appropriate error message
      final message = ApiErrorHandler.getMessage(e);

      // Emit the error state with the error message
      emit(ArticlesPageError(message));
    }
  }
}
