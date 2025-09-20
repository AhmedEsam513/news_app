import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:news_app/core/models/article_model.dart';
import 'package:news_app/core/utils/app_constants.dart';
import 'package:news_app/core/widgets/app_bar_button.dart';
import 'package:news_app/features/home/views/widgets/header_widget.dart';
import 'package:url_launcher/url_launcher.dart';

class ArticleDetailsPage extends StatelessWidget {
  final Article article;

  const ArticleDetailsPage({super.key, required this.article});

  // Function to open the article URL
  Future<void> openArticleUrl(String? url, BuildContext context) async {
    if (url == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("No URL found !")));
    } else {
      await launchUrl(
        Uri.parse(article.url!),
        mode: LaunchMode.externalApplication,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    final deviceSize = MediaQuery.sizeOf(context);
    final isTablet = deviceSize.width > 600;

    // Date Formatting
    final formattedDate =
        article.publishedAt != null
            ? DateFormat.yMMMMd().format(DateTime.parse(article.publishedAt!))
            : " ";

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: AppBarButton(
          icon: Icons.arrow_back,
          onPressed: () {
            Navigator.of(context).pop();
          },
          padding: 8.0,
        ),
        actions: [
          AppBarButton(
            icon: Icons.article,
            onPressed: () async {
              await openArticleUrl(article.url, context);
            },
            padding: 8.0,
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                Image.network(
                  article.urlToImage ?? AppConstants.imagePlaceholder,
                  height: deviceSize.height * 0.51,
                  errorBuilder:
                      (context, error, stackTrace) => Image.network(
                        AppConstants.imagePlaceholder,
                        height: deviceSize.height * 0.51,
                      ),
                  width: deviceSize.width,
                  fit: BoxFit.cover,
                ),
                Container(
                  height: deviceSize.height * 0.51,
                  width: deviceSize.width,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Colors.black.withAlpha(150)],
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsetsDirectional.only(
                      top: deviceSize.height * 0.28,
                      start: deviceSize.width * 0.05,
                      end: deviceSize.width * 0.05,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          article.title ?? "Title",
                          style: themeData.textTheme.headlineMedium!.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                        SizedBox(height: deviceSize.height * 0.015),
                        Text(
                          "Trending . $formattedDate",
                          style: themeData.textTheme.titleMedium!.copyWith(
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsetsDirectional.only(
                      top: deviceSize.height * 0.46,
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(40),
                          topRight: Radius.circular(40),
                        ),
                        color: Colors.white,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            HeaderWidget(
                              height: deviceSize.height * 0.038,
                              width:
                                  isTablet
                                      ? deviceSize.width * 0.15
                                      : deviceSize.width * 0.25,
                              title: "Source",
                              icon: Icons.person_outline,
                              topPadding: deviceSize.height * 0.001,
                              leftPadding: deviceSize.width * 0.02,
                            ),
                            SizedBox(height: deviceSize.height * 0.012),
                            Row(
                              children: [
                                SizedBox(width: deviceSize.width * 0.02),
                                Flexible(
                                  child: Text(
                                    article.source?.name ?? "UNKNOWN",
                                    style: themeData.textTheme.titleLarge!
                                        .copyWith(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 20,
                                        ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                SizedBox(width: deviceSize.width * 0.012),
                                if (article.source?.name != null)
                                  Icon(
                                    Icons.verified,
                                    color: Colors.blueAccent,
                                    size: 20,
                                  ),
                              ],
                            ),
                            SizedBox(height: deviceSize.height * 0.005),
                            Divider(),
                            SizedBox(height: deviceSize.height * 0.02),
                            HeaderWidget(
                              height: deviceSize.height * 0.038,
                              width:
                                  isTablet
                                      ? deviceSize.width * 0.2
                                      : deviceSize.width * 0.34,
                              title: "Description",
                              icon: Icons.description_outlined,
                              topPadding: deviceSize.height * 0.001,
                              leftPadding: deviceSize.width * 0.027,
                            ),
                            SizedBox(height: deviceSize.height * 0.012),
                            Text(
                              article.description ?? "Description",
                              style: themeData.textTheme.titleLarge!.copyWith(
                                fontSize: 20,
                              ),
                            ),
                            SizedBox(height: deviceSize.height * 0.005),
                            Divider(),
                            SizedBox(height: deviceSize.height * 0.02),
                            HeaderWidget(
                              height: deviceSize.height * 0.038,
                              width:
                                  isTablet
                                      ? deviceSize.width * 0.17
                                      : deviceSize.width * 0.28,
                              title: "Content",
                              icon: Icons.description_outlined,
                              topPadding: deviceSize.height * 0.001,
                              leftPadding: deviceSize.width * 0.027,
                            ),
                            SizedBox(height: deviceSize.height * 0.015),

                            Text(
                              article.content?.split("[")[0] ?? "Content",
                              style: themeData.textTheme.titleLarge!.copyWith(
                                fontSize: 20,
                              ),
                            ),
                            //SizedBox(height: deviceSize.height * 0.03),
                            Center(
                              child: TextButton(
                                onPressed: () async {
                                  await openArticleUrl(article.url, context);
                                },
                                child: Text(
                                  "See full article",
                                  style: themeData.textTheme.titleMedium!
                                      .copyWith(color: Colors.blueAccent),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
