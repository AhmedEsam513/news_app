import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/models/article_model.dart';
import 'package:news_app/core/utils/api_error_handling.dart';
import 'package:news_app/features/search/models/everything_request.dart';
import 'package:news_app/features/search/services/search_api_services.dart';

part 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit() : super(SearchInitial());

  final SearchApiServices _searchApiServices = SearchApiServices();

  /// Searches for articles based on the provided keyword.
  void search(String keyword) async {
    // Emit the loading state
    emit(SearchLoading());

    // Create the request body object with the provided keyword
    final query = EverythingRequest(q: keyword);

    // Make the API call and handle the response
    try {
      final response = await _searchApiServices.getEverything(query);

      // Emit the loaded state with the articles or an empty list if null
      emit(SearchLoaded(response.articles ?? []));
    } catch (e) {
      // Get the appropriate error message
      final message = ApiErrorHandler.getMessage(e);

      // Emit the error state with the error message
      emit(SearchError(message));
    }
  }
}
