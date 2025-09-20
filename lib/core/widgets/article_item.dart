import "package:flutter/material.dart";
import "package:intl/intl.dart";
import "package:news_app/core/models/article_model.dart";
import "package:news_app/core/utils/app_constants.dart";
import "package:news_app/core/utils/navigation/app_routes.dart";

class ArticleItem extends StatelessWidget {
  final Article article;

  const ArticleItem({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    final deviceSize = MediaQuery.of(context).size;

    debugPrint(article.urlToImage);

    final formattedDate =
        article.publishedAt != null
            ? DateFormat.yMMMd().format(DateTime.parse(article.publishedAt!))
            : " ";

    return Padding(
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: deviceSize.width * 0.03,
        vertical: deviceSize.height * 0.01,
      ),
      child: InkWell(
        onTap: () {
          Navigator.of(
            context,
          ).pushNamed(AppRoutes.articleDetailsPage, arguments: article);
        },
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(30.0),
              child: Image.network(
                article.urlToImage ?? AppConstants.imagePlaceholder,
                height: deviceSize.height * 0.18,
                width: deviceSize.width * 0.41,
                fit: BoxFit.cover,
                errorBuilder:
                    (context, error, stackTrace) => Image.network(
                      AppConstants.imagePlaceholder,
                      height: deviceSize.height * 0.18,
                      width: deviceSize.width * 0.41,
                      fit: BoxFit.cover,
                    ),
              ),
            ),
            SizedBox(width: deviceSize.width * 0.02),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          article.source?.name ?? "UNKNOWN",
                          style: themeData.textTheme.titleMedium!.copyWith(
                            color: Colors.grey,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      SizedBox(width: deviceSize.width * 0.01),
                      if (article.source?.name != null)
                        Icon(Icons.verified, color: Colors.grey, size: 15),
                    ],
                  ),
                  SizedBox(height: deviceSize.height * 0.007),
                  Text(
                    article.title ?? "Title",
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: themeData.textTheme.titleLarge!.copyWith(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: deviceSize.height * 0.007),
                  Text(
                    formattedDate,
                    style: themeData.textTheme.titleMedium!.copyWith(
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
