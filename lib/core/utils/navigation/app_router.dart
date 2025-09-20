import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/models/article_model.dart';
import 'package:news_app/core/utils/navigation/app_routes.dart';
import 'package:news_app/features/authentication/views/pages/login_page.dart';
import 'package:news_app/features/home/home_cubit/home_cubit.dart';
import 'package:news_app/features/home/views/pages/article_details_page.dart';
import 'package:news_app/features/authentication/views/pages/change_api_key_page.dart';
import 'package:news_app/features/home/views/pages/home_page.dart';
import 'package:news_app/features/search/search_cubit/search_cubit.dart';
import 'package:news_app/features/search/views/pages/search_page.dart';

class AppRouter {
  static Route onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.loginPage:
        return MaterialPageRoute(builder: (_) => LoginPage());
      case AppRoutes.homePage:
        return MaterialPageRoute(
          builder:
              (_) => BlocProvider(
                create:
                    (context) =>
                        HomeCubit()
                          ..getTopHeadlines()
                          ..getLatestNews(),
                child: HomePage(),
              ),
        );
      case AppRoutes.articleDetailsPage:
        return MaterialPageRoute(
          builder: (_) {
            final article = settings.arguments as Article;
            return ArticleDetailsPage(article: article);
          },
        );
      case AppRoutes.searchPage:
        return MaterialPageRoute(
          builder: (_) {
            return BlocProvider(
              create: (context) => SearchCubit(),
              child: SearchPage(),
            );
          },
        );
        case AppRoutes.changeApiKeyPage:
        return MaterialPageRoute(
          builder: (_) {
            return ChangeApiKeyPage();
          },
        );
      default:
        return MaterialPageRoute(
          builder:
              (context) => Scaffold(
                body: Center(
                  child: Text("No Route Found for ${settings.name}"),
                ),
              ),
        );
    }
  }
}
