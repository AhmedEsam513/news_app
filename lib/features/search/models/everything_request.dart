class EverythingRequest {
  String? q;
  String? searchIn;
  String? sources;
  String? domains;
  String? excludeDomains;
  String? from;
  String? to;
  String? language;
  String? sortBy;
  int? pageSize;
  int? page;

  EverythingRequest({
    this.q,
    this.searchIn,
    this.sources,
    this.domains,
    this.excludeDomains,
    this.from,
    this.to,
    this.language,
    this.sortBy,
    this.pageSize,
    this.page,
  });

  Map<String, dynamic> toJson() {
    Map<String, dynamic> data = {};

    if (q != null) {
      data['q'] = q;
    }

    if (searchIn != null) {
      data['searchIn'] = searchIn;
    }
    if (sources != null) {
      data['sources'] = sources;
    }
    if (domains != null) {
      data['domains'] = domains;
    }
    if (excludeDomains != null) {
      data['excludeDomains'] = excludeDomains;
    }
    if (from != null) {
      data['from'] = from;
    }
    if (to != null) {
      data['to'] = to;
    }
    if (language != null) {
      data['language'] = language;
    }
    if (sortBy != null) {
      data['sortBy'] = sortBy;
    }
    if (pageSize != null) {
      data['pageSize'] = pageSize;
    }
    if (page != null) {
      data['page'] = page;
    }

    return data;
  }
}
