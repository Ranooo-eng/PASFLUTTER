import 'package:flutter/material.dart';

class FoodImage extends StatelessWidget {
  final String url;
  final double? height;
  final double? width;
  final double radius;

  const FoodImage({
    super.key,
    required this.url,
    this.height,
    this.width,
    this.radius = 0,
  });

  @override
  Widget build(BuildContext context) {
    final fallback = Container(
      height: height,
      width: width,
      color: Colors.grey[200],
      child: const Icon(Icons.restaurant, size: 36, color: Colors.grey),
    );
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: url.isEmpty
          ? fallback
          : Image.network(
              url,
              height: height,
              width: width,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => fallback,
            ),
    );
  }
}