import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news_app/core/utils/app_constants.dart';
import 'package:news_app/core/widgets/app_bar_button.dart';
import 'package:news_app/core/widgets/article_item.dart';
import 'package:news_app/features/search/search_cubit/search_cubit.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  @override
  Widget build(BuildContext context) {
    final deviceSize = MediaQuery.sizeOf(context);
    final themeData = Theme.of(context);

    final searchCubit = BlocProvider.of<SearchCubit>(context);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: deviceSize.width * 0.05,
                vertical: deviceSize.height * 0.02,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppBarButton(
                    icon: Icons.arrow_back,
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                  SizedBox(height: deviceSize.height * 0.025),
                  Text(
                    "Discover",
                    style: themeData.textTheme.headlineLarge!.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    "News form all around the world",
                    style: themeData.textTheme.titleMedium!.copyWith(
                      color: Colors.grey,
                    ),
                  ),
                  SizedBox(height: deviceSize.height * 0.015),
                  SearchBar(
                    elevation: WidgetStateProperty.all(4),
                    leading: const Icon(Icons.search),
                    hintText: "Search",
                    hintStyle: WidgetStateProperty.all(
                      TextStyle(color: Colors.grey),
                    ),
                    backgroundColor: WidgetStateProperty.all(
                      Colors.grey.shade200,
                    ),
                    onChanged: (value) {
                      if (value.isNotEmpty) {
                        searchCubit.search(value);
                      }
                    },
                  ),
                  SizedBox(height: deviceSize.height * 0.025),
                ],
              ),
            ),

            BlocBuilder<SearchCubit, SearchState>(
              bloc: searchCubit,
              buildWhen:
                  (previous, current) =>
                      current is SearchLoaded ||
                      current is SearchError ||
                      current is SearchLoading,
              builder: (context, state) {
                if (state is SearchLoading) {
                  return const Center(
                    child: CircularProgressIndicator.adaptive(),
                  );
                } else if (state is SearchLoaded) {
                  if (state.articles.isEmpty) {
                    return Column(
                      children: [
                        SizedBox(height: deviceSize.height * 0.1),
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
                } else if (state is SearchError) {
                  return Center(child: Text(state.message));
                } else {
                  return const SizedBox.shrink();
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
