import 'package:flutter/material.dart';

class HeadlineTitleWidget extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const HeadlineTitleWidget({
    super.key,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    final deviceSize = MediaQuery.sizeOf(context);

    return Padding(
      padding: EdgeInsetsDirectional.only(
        start: deviceSize.width * 0.03,
        end: deviceSize.width * 0.03,
        top: deviceSize.height * 0.01,
        bottom: deviceSize.height * 0.01,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: themeData.textTheme.titleLarge!.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          TextButton(
            onPressed: onTap,
            child: Text(
              "view all",
              style: themeData.textTheme.titleMedium!.copyWith(
                color: Colors.blueAccent,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
