class AppConstants {

  // API Constants
  static const String apiKey = "28c22c3c7f3b48fbad688e71532027fb";
  static const String baseUrl = "https://newsapi.org/";
  static const String headlinesEndpoint = "v2/top-headlines";
  static const String everythingEndpoint = "v2/everything";
  static const String sourcesEndpoint = "v2/top-headlines/sources";

  // New API Key
  static String? newApiKey;

  // Image Constants
  static const String imagePlaceholder =
      "https://upload.wikimedia.org/wikipedia/commons/thumb/3/3f/Placeholder_view_vector.svg/330px-Placeholder_view_vector.svg.png";
  static const String noArticlesFoundImage = "assets/images/empty.png";
  static const String loginImage = "assets/images/key.png";
}

// Categories
enum Category {
  general,
  business,
  entertainment,
  health,
  science,
  sports,
  technology,
}
