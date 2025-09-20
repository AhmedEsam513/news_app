import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:news_app/core/models/article_model.dart';
import 'package:news_app/core/utils/app_constants.dart';
import 'package:news_app/core/utils/navigation/app_routes.dart';

class CarouselSliderItem extends StatelessWidget {
  final Article article;

  const CarouselSliderItem({super.key, required this.article});

  @override
  Widget build(BuildContext context) {
    final deviceSize = MediaQuery.sizeOf(context);
    final themeData = Theme.of(context);

    final formattedDate =
        article.publishedAt != null
            ? DateFormat.yMMMd().format(DateTime.parse(article.publishedAt!))
            : " ";

    return InkWell(
      onTap: () {
        Navigator.of(
          context,
        ).pushNamed(AppRoutes.articleDetailsPage, arguments: article);
      },
      child: Stack(
        alignment: AlignmentDirectional.bottomStart,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(17.0),
            child: Image.network(
              article.urlToImage ?? AppConstants.imagePlaceholder,
              height: deviceSize.height * 0.3,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Container(
              height: deviceSize.height * 0.1,
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha(170),
                    spreadRadius: 7,
                    blurRadius: 10,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Flexible(
                    child: Row(
                      children: [
                        Flexible(
                          child: Text(
                            article.source?.name ?? "UNKNOWN",
                            style: themeData.textTheme.titleSmall!.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ),
                        SizedBox(width: deviceSize.width * 0.01),
                        if (article.source?.name != null)
                          Icon(
                            Icons.verified,
                            color: Colors.blueAccent,
                            size: 15,
                          ),
                        Text(
                          " . $formattedDate",
                          style: themeData.textTheme.titleSmall!.copyWith(
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: deviceSize.height * 0.01),
                  Text(
                    article.title ?? "",
                    textAlign: TextAlign.start,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: themeData.textTheme.titleLarge!.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
