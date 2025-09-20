part of 'home_cubit.dart';

class HomeState {}

final class HomeInitial extends HomeState {}

// Top Headlines States
final class TopHeadlinesLoading extends HomeState {}

final class TopHeadlinesLoaded extends HomeState {
  final List<Article> articles;

  TopHeadlinesLoaded({required this.articles});
}

final class TopHeadlinesError extends HomeState {
  final String message;

  TopHeadlinesError(this.message);
}

// Latest News States
final class LatestNewsLoading extends HomeState {}

final class LatestNewsLoaded extends HomeState {
  final List<Article> articles;

  LatestNewsLoaded({required this.articles});
}

final class LatestNewsError extends HomeState {
  final String message;

  LatestNewsError(this.message);
}

// Articles Page States
final class ArticlesPageLoading extends HomeState {}

final class ArticlesPageLoaded extends HomeState {
  final List<Article> articles;
  final String? category;

  ArticlesPageLoaded({this.category, required this.articles});
}

final class ArticlesPageError extends HomeState {
  final String message;

  ArticlesPageError(this.message);
}

// Category Selected State
final class CategorySelected extends HomeState {
  final String category;

  CategorySelected(this.category);
}
