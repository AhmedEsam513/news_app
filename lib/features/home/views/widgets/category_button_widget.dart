import 'package:flutter/material.dart';

class CategoryButtonWidget extends StatelessWidget {
  final String categoryName;
  final bool isSelected;
  final VoidCallback? onTap;

  const CategoryButtonWidget({
    super.key,
    required this.categoryName,
    required this.isSelected,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final themeData = Theme.of(context);
    final deviceSize = MediaQuery.sizeOf(context);
    final isTablet = deviceSize.width > 600;

    return Container(
      margin: EdgeInsetsDirectional.only(end: deviceSize.width * 0.02),
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: deviceSize.width * 0.05,
        vertical:
            isTablet ? deviceSize.height * 0.01 : deviceSize.height * 0.008,
      ),
      decoration: BoxDecoration(
        color: isSelected ? Colors.blueAccent : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(20.0),
      ),
      child: InkWell(
        onTap: onTap,
        child: Text(
          categoryName,
          style:
              isTablet
                  ? themeData.textTheme.titleLarge!.copyWith(
                    color: isSelected ? Colors.white : Colors.grey,
                  )
                  : themeData.textTheme.titleMedium!.copyWith(
                    color: isSelected ? Colors.white : Colors.grey,
                  ),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
