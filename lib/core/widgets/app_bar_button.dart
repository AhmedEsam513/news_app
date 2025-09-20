import 'package:flutter/material.dart';

class AppBarButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final double padding;
  final double iconSize;

  const AppBarButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.padding = 0.0,
    this.iconSize = 21,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(padding),
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.grey.shade200,
        ),
        child: IconButton(
          icon: Icon(icon, size: iconSize),
          onPressed: onPressed,
        ),
      ),
    );
  }
}
