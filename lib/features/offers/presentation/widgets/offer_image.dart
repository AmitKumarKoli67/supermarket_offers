import 'package:flutter/material.dart';

/// Displays a network product image with loading and offline/error fallbacks.
class OfferImage extends StatelessWidget {
  final String imageUrl;
  final double? width;
  final double? height;
  final BorderRadius borderRadius;

  const OfferImage({
    super.key,
    required this.imageUrl,
    this.width,
    this.height,
    this.borderRadius = BorderRadius.zero,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: Image.network(
        imageUrl,
        width: width,
        height: height,
        fit: BoxFit.cover,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return _PlaceholderBox(
            width: width,
            height: height,
            child: const Center(
              child: SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
          );
        },
        errorBuilder: (context, error, stackTrace) {
          return _PlaceholderBox(
            width: width,
            height: height,
            child: Center(
              child: Icon(
                Icons.local_grocery_store_outlined,
                size: 36,
                color: Colors.grey.shade500,
              ),
            ),
          );
        },
      ),
    );
  }
}

class _PlaceholderBox extends StatelessWidget {
  final double? width;
  final double? height;
  final Widget child;

  const _PlaceholderBox({
    required this.width,
    required this.height,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      color: Colors.grey.shade200,
      child: child,
    );
  }
}
