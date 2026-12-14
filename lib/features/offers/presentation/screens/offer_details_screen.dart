import 'package:flutter/material.dart';
import 'package:supermarket_offers/features/data/models/offer_model.dart';
import 'package:supermarket_offers/features/offers/presentation/widgets/discount_badge.dart';
import 'package:supermarket_offers/features/offers/presentation/widgets/offer_image.dart';
import 'package:supermarket_offers/features/offers/presentation/widgets/supermarket_badge.dart';

/// Displays full details for a selected supermarket offer.
class OfferDetailsScreen extends StatelessWidget {
  final OfferModel offer;

  const OfferDetailsScreen({super.key, required this.offer});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Offer Details'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 700),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    OfferImage(
                      imageUrl: offer.imageUrl,
                      width: double.infinity,
                      height: 260,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    Positioned(
                      top: 12,
                      right: 12,
                      child: DiscountBadge(
                        discountPercentage: offer.discountPercentage,
                        large: true,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: SupermarketBadge(
                        supermarket: offer.supermarket,
                        large: true,
                      ),
                    ),
                    Chip(label: Text(offer.category)),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  offer.productName,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                _PriceSummaryCard(offer: offer),
                const SizedBox(height: 16),
                Text(
                  'Description',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  offer.description,
                  style: theme.textTheme.bodyLarge?.copyWith(height: 1.4),
                ),
                const SizedBox(height: 20),
                Text(
                  'Offer Information',
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Card(
                  elevation: 0,
                  color: theme.colorScheme.surfaceContainerLow,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    children: [
                      _InfoRow(
                        icon: Icons.store_outlined,
                        label: 'Supermarket',
                        value: offer.supermarket,
                      ),
                      const Divider(height: 1),
                      _InfoRow(
                        icon: Icons.category_outlined,
                        label: 'Category',
                        value: offer.category,
                      ),
                      const Divider(height: 1),
                      _InfoRow(
                        icon: Icons.date_range_outlined,
                        label: 'Valid Period',
                        value: '${offer.validFrom} to ${offer.validUntil}',
                      ),
                      const Divider(height: 1),
                      _InfoRow(
                        icon: Icons.tag_outlined,
                        label: 'Offer ID',
                        value: '#${offer.id}',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PriceSummaryCard extends StatelessWidget {
  final OfferModel offer;

  const _PriceSummaryCard({required this.offer});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 0,
      color: Colors.green.withValues(alpha: 0.08),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Offer Price',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: Colors.grey.shade700,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: [
                    Text(
                      '\$${offer.discountedPrice.toStringAsFixed(2)}',
                      style: theme.textTheme.headlineMedium?.copyWith(
                        color: Colors.green.shade700,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 10),
                    Text(
                      '\$${offer.originalPrice.toStringAsFixed(2)}',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: Colors.grey.shade600,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.green.shade700,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'Save \$${offer.savings.toStringAsFixed(2)}',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      dense: true,
      leading: Icon(icon, size: 20),
      title: Text(label),
      trailing: Text(
        value,
        style: const TextStyle(fontWeight: FontWeight.w600),
      ),
    );
  }
}
