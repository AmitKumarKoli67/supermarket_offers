import 'package:flutter/material.dart';

/// Displays a highlighted discount percentage badge (e.g. "38% OFF").
class DiscountBadge extends StatelessWidget {
  final int discountPercentage;
  final bool large;

  const DiscountBadge({
    super.key,
    required this.discountPercentage,
    this.large = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: large ? 12 : 8,
        vertical: large ? 6 : 4,
      ),
      decoration: BoxDecoration(
        color: Colors.red.shade600,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        '$discountPercentage% OFF',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: large ? 14 : 12,
        ),
      ),
    );
  }
}
