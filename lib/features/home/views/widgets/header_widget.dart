import 'package:flutter/material.dart';

class HeaderWidget extends StatelessWidget {

  final double height;
  final double width;
  final String title;
  final IconData icon;
  final double topPadding;
  final double leftPadding;

  const HeaderWidget({
    super.key,
    required this.height,
    required this.width,
    required this.title,
    required this.icon,
    required this.topPadding,
    required this.leftPadding,
  });

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);

    return Container(
      height: height,
      width: width,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30.0),
        color: Colors.grey.shade300,
      ),
      child: Padding(
        padding: EdgeInsets.only(top: topPadding, left: leftPadding),
        child: Row(
          children: [
            Icon(icon, color: Colors.blueAccent,),
            SizedBox(width: width * 0.02),
            Text(
              title,
              textAlign: TextAlign.center,
              style: themeData.textTheme.titleMedium!.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
