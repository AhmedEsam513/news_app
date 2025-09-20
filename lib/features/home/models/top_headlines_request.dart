class TopHeadlinesRequest {
  String? country;
  String? category;
  String? sources;
  String? q;
  int? pageSize;
  int? page;

  TopHeadlinesRequest({
    this.country,
    this.category,
    this.sources,
    this.q,
    this.pageSize,
    this.page,
  });

  Map<String, dynamic> toMap() {
    final Map<String, dynamic> body = {};

    if (country != null) {
      body.addAll({"country": country});
    }
    if (category != null) {
      body.addAll({"category": category});
    }
    if (sources != null) {
      body.addAll({"sources": sources});
    }
    if (q != null) {
      body.addAll({"q": q});
    }
    if (pageSize != null) {
      body.addAll({"pageSize": pageSize});
    }
    if (page != null) {
      body.addAll({"page": page});
    }
    return body;
  }
}
