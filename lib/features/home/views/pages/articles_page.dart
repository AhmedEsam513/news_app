import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/utils/app_constants.dart';
import 'package:news_app/core/widgets/article_item.dart';
import 'package:news_app/features/home/home_cubit/home_cubit.dart';
import 'package:news_app/features/home/views/widgets/category_button_widget.dart';

class ArticlesPage extends StatelessWidget {
  const ArticlesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final deviceSize = MediaQuery.sizeOf(context);
    final themeData = Theme.of(context);

    // Get the HomeCubit instance
    final homeCubit = BlocProvider.of<HomeCubit>(context);

    // Fetch articles when the page is loaded
    homeCubit.getArticles();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'News',
          style: themeData.textTheme.titleLarge!.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),

      body: Column(
        children: [
          Padding(
            padding: EdgeInsetsDirectional.only(
              start: deviceSize.width * 0.03,
              end: deviceSize.width * 0.03,
              top: deviceSize.height * 0.025,
            ),
            child: SizedBox(
              height: deviceSize.height * 0.042,
              child: ListView.builder(
                itemCount: Category.values.length,
                itemBuilder: (context, index) {
                  final category = Category.values[index].name;
                  return BlocBuilder<HomeCubit, HomeState>(
                    bloc: homeCubit,
                    buildWhen:
                        (previous, current) => current is CategorySelected,
                    builder: (context, state) {
                      if (state is CategorySelected &&
                          state.category == category) {
                        return CategoryButtonWidget(
                          categoryName: category,
                          isSelected: true,
                        );
                      }
                      return CategoryButtonWidget(
                        categoryName: category,
                        onTap: () {
                          homeCubit.filterByCategory(category);
                        },
                        isSelected: false,
                      );
                    },
                  );
                },
                scrollDirection: Axis.horizontal,
              ),
            ),
          ),
          SizedBox(height: deviceSize.height * 0.02),
          BlocBuilder<HomeCubit, HomeState>(
            bloc: homeCubit,
            buildWhen:
                (previous, current) =>
                    current is ArticlesPageLoaded ||
                    current is ArticlesPageError ||
                    current is ArticlesPageLoading,
            builder: (context, state) {
              if (state is ArticlesPageLoading) {
                return Column(
                  children: [
                    SizedBox(height: deviceSize.height * 0.32),
                    CircularProgressIndicator.adaptive(),
                  ],
                );
              } else if (state is ArticlesPageLoaded) {
                // Check if the articles list is empty
                if (state.articles.isEmpty) {
                  return Column(
                    children: [
                      SizedBox(height: deviceSize.height * 0.17),
                      Image.asset(
                        AppConstants.noArticlesFoundImage,
                        height: deviceSize.height * 0.22,
                      ),
                      SizedBox(height: deviceSize.height * 0.04),
                      Text(
                        "No articles found !",
                        style: themeData.textTheme.headlineSmall!.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  );
                } else {
                  return Expanded(
                    child: ListView.builder(
                      itemCount: state.articles.length,
                      itemBuilder: (context, index) {
                        final article = state.articles[index];
                        return ArticleItem(article: article);
                      },
                    ),
                  );
                }
              } else if (state is ArticlesPageError) {
                return Center(child: Text(state.message));
              } else {
                return const SizedBox.shrink();
              }
            },
          ),
        ],
      ),
    );
  }
}
