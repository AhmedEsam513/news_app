import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:news_app/core/models/article_model.dart';
import 'package:news_app/features/home/views/widgets/carousel_slider_item.dart';

class CustomCarouselSlider extends StatefulWidget {
  final List<Article> articles;
  final List<String> imgList;

  const CustomCarouselSlider({
    super.key,
    required this.articles,
    required this.imgList,
  });

  @override
  State<CustomCarouselSlider> createState() => _CustomCarouselSliderState();
}

class _CustomCarouselSliderState extends State<CustomCarouselSlider> {
  int _current = 0;
  final CarouselSliderController _controller = CarouselSliderController();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider(
          items:
              widget.articles
                  .map((article) => CarouselSliderItem(article: article))
                  .toList(),
          carouselController: _controller,
          options: CarouselOptions(
            autoPlay: true,
            enlargeCenterPage: true,
            aspectRatio: 1.65,
            onPageChanged: (index, reason) {
              setState(() {
                _current = index;
              });
            },
          ),
        ),
        SizedBox(height: 15),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children:
              widget.imgList.asMap().entries.map((entry) {
                return GestureDetector(
                  onTap: () => _controller.animateToPage(entry.key),
                  child: Container(
                    width: _current == entry.key ? 30 : 12.0,
                    height: 10.0,
                    margin: EdgeInsets.symmetric(
                      vertical: 8.0,
                      horizontal: 4.0,
                    ),
                    decoration: BoxDecoration(
                      borderRadius:
                          _current == entry.key
                              ? BorderRadius.circular(9.0)
                              : null,
                      shape:
                          _current == entry.key
                              ? BoxShape.rectangle
                              : BoxShape.circle,
                      color:
                          _current == entry.key
                              ? Colors.blueAccent
                              : Colors.grey,
                    ),
                  ),
                );
              }).toList(),
        ),
      ],
    );
  }
}
