import 'package:flutter/material.dart';

/// Displays a supermarket name alongside a simple placeholder logo icon.
class SupermarketBadge extends StatelessWidget {
  final String supermarket;
  final bool large;

  const SupermarketBadge({
    super.key,
    required this.supermarket,
    this.large = false,
  });

  @override
  Widget build(BuildContext context) {
    final style = _styleForSupermarket(supermarket);
    final avatarSize = large ? 28.0 : 22.0;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          radius: avatarSize / 2,
          backgroundColor: style.color.withValues(alpha: 0.15),
          child: Icon(
            style.icon,
            size: large ? 16 : 13,
            color: style.color,
          ),
        ),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            supermarket,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: large ? 15 : 13,
              color: Colors.grey.shade800,
            ),
          ),
        ),
      ],
    );
  }

  _SupermarketStyle _styleForSupermarket(String name) {
    switch (name) {
      case 'SuperMart':
        return const _SupermarketStyle(
          color: Colors.green,
          icon: Icons.storefront,
        );
      case 'DailyMart':
        return const _SupermarketStyle(
          color: Colors.blue,
          icon: Icons.shopping_bag,
        );
      case 'FreshStore':
        return const _SupermarketStyle(
          color: Colors.orange,
          icon: Icons.eco,
        );
      default:
        return const _SupermarketStyle(
          color: Colors.teal,
          icon: Icons.local_grocery_store,
        );
    }
  }
}

class _SupermarketStyle {
  final Color color;
  final IconData icon;

  const _SupermarketStyle({required this.color, required this.icon});
}
