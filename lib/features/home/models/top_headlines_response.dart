import 'package:news_app/core/models/article_model.dart';

class TopHeadlinesResponse {
  String? status;
  int? totalResults;
  List<Article>? articles;

  TopHeadlinesResponse({this.status, this.totalResults, this.articles});

  TopHeadlinesResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    totalResults = json['totalResults'];
    if (json['articles'] != null) {
      articles = <Article>[];
      json['articles'].forEach((articleMap) {
        articles!.add(Article.fromJson(articleMap));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};

    data['status'] = status;
    data['totalResults'] = totalResults;
    if (articles != null) {
      data['articles'] = articles!.map((article) => article.toJson()).toList();
    }
    return data;
  }
}
