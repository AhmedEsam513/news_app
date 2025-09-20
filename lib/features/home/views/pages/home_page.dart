import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/utils/app_constants.dart';
import 'package:news_app/core/utils/navigation/app_routes.dart';
import 'package:news_app/features/home/home_cubit/home_cubit.dart';
import 'package:news_app/features/home/views/pages/articles_page.dart';
import 'package:news_app/features/home/views/widgets/custom_carousel_slider.dart';
import 'package:news_app/features/home/views/widgets/drawer_widget.dart';
import 'package:news_app/features/home/views/widgets/headline_title_widget.dart';
import 'package:news_app/core/widgets/article_item.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final deviceSize = MediaQuery.of(context).size;
    final themeData = Theme.of(context);

    // Get the HomeCubit instance
    final homeCubit = BlocProvider.of<HomeCubit>(context);

    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () {
              Navigator.of(context).pushNamed(AppRoutes.searchPage);
            },
          ),
        ],
        title: Text(
          "News App",
          style: Theme.of(
            context,
          ).textTheme.titleLarge!.copyWith(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: RefreshIndicator.adaptive(
        onRefresh: () async {
          homeCubit.getTopHeadlines();
          homeCubit.getLatestNews();
        },
        color: Colors.blueAccent,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            children: [
              HeadlineTitleWidget(
                title: "Breaking News",
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder:
                          (_) => BlocProvider.value(
                            value: BlocProvider.of<HomeCubit>(context),
                            child: ArticlesPage(),
                          ),
                    ),
                  );
                },
              ),
              BlocBuilder<HomeCubit, HomeState>(
                bloc: homeCubit,
                buildWhen:
                    (previous, current) =>
                        current is TopHeadlinesLoaded ||
                        current is TopHeadlinesLoading ||
                        current is TopHeadlinesError,
                builder: (context, state) {
                  if (state is TopHeadlinesLoading ||
                      state is LatestNewsLoading) {
                    return SizedBox(
                      height: deviceSize.height * 0.3,
                      child: Center(
                        child: CircularProgressIndicator.adaptive(),
                      ),
                    );
                  } else if (state is TopHeadlinesLoaded) {
                    // Check if the articles list is empty
                    if (state.articles.isEmpty) {
                      return Column(
                        children: [
                          SizedBox(height: deviceSize.height * 0.01),
                          Image.asset(
                            AppConstants.noArticlesFoundImage,
                            height: deviceSize.height * 0.15,
                          ),
                          SizedBox(height: deviceSize.height * 0.02),
                          Text(
                            "No articles found !",
                            style: themeData.textTheme.titleLarge!.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: deviceSize.height * 0.02),
                        ],
                      );
                    } else {
                      List<String> imgList = [];
                      for (var article in state.articles) {
                        imgList.add(
                          article.urlToImage ?? AppConstants.imagePlaceholder,
                        );
                      }
                      return CustomCarouselSlider(
                        articles: state.articles,
                        imgList: imgList,
                      );
                    }
                  } else if (state is TopHeadlinesError) {
                    return Center(child: Text(state.message));
                  } else {
                    debugPrint(state.toString());
                    return Center(child: Text("Something went wrong"));
                  }
                },
              ),
              HeadlineTitleWidget(
                title: "Latest News",
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder:
                          (_) => BlocProvider.value(
                            value: BlocProvider.of<HomeCubit>(context),
                            child: ArticlesPage(),
                          ),
                    ),
                  );
                },
              ),
              BlocBuilder<HomeCubit, HomeState>(
                bloc: homeCubit,
                buildWhen:
                    (previous, current) =>
                        current is LatestNewsLoaded ||
                        current is LatestNewsLoading ||
                        current is LatestNewsError,
                builder: (context, state) {
                  if (state is LatestNewsLoading) {
                    return Center(child: CircularProgressIndicator.adaptive());
                  } else if (state is LatestNewsLoaded) {
                    if (state.articles.isEmpty) {
                      return Column(
                        children: [
                          SizedBox(height: deviceSize.height * 0.01),
                          Image.asset(
                            AppConstants.noArticlesFoundImage,
                            height: deviceSize.height * 0.15,
                          ),
                          SizedBox(height: deviceSize.height * 0.02),
                          Text(
                            "No articles found !",
                            style: themeData.textTheme.titleLarge!.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: deviceSize.height * 0.02),
                        ],
                      );
                    } else {
                      return ListView.builder(
                        itemCount: state.articles.length,
                        itemBuilder:
                            (context, index) =>
                                ArticleItem(article: state.articles[index]),
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                      );
                    }
                  } else if (state is LatestNewsError) {
                    return Center(child: Text(state.message));
                  } else {
                    return Center(child: Text("Something went wrong"));
                  }
                },
              ),
            ],
          ),
        ),
      ),
      drawer: DrawerWidget(),
    );
  }
}
