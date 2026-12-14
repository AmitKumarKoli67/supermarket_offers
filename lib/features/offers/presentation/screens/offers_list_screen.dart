import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supermarket_offers/features/data/models/offer_model.dart';
import 'package:supermarket_offers/features/offers/presentation/provider/offers_provider.dart';
import 'package:supermarket_offers/features/offers/presentation/screens/offer_details_screen.dart';
import 'package:supermarket_offers/features/offers/presentation/widgets/offer_card.dart';
import 'package:supermarket_offers/features/offers/presentation/widgets/offers_state_view.dart';

/// Home screen displaying searchable and filterable supermarket offers.
class OffersListScreen extends StatefulWidget {
  const OffersListScreen({super.key});

  @override
  State<OffersListScreen> createState() => _OffersListScreenState();
}

class _OffersListScreenState extends State<OffersListScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _clearAllFilters(OffersProvider provider) {
    _searchController.clear();
    provider.clearFilters();
  }

  void _openDetails(OfferModel offer) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => OfferDetailsScreen(offer: offer),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<OffersProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Supermarket Offers'),
        actions: [
          if (provider.hasActiveFilters)
            TextButton(
              onPressed: () => _clearAllFilters(provider),
              child: const Text('Reset'),
            ),
        ],
      ),
      body: Column(
        children: [
          _SearchAndFilterBar(
            provider: provider,
            searchController: _searchController,
          ),
          Expanded(
            child: _buildBody(provider),
          ),
        ],
      ),
    );
  }

  Widget _buildBody(OffersProvider provider) {
    if (provider.isLoading) {
      return const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 12),
            Text('Loading offers...'),
          ],
        ),
      );
    }

    if (provider.errorMessage != null) {
      return OffersStateView(
        icon: Icons.error_outline,
        title: 'Something went wrong',
        subtitle: provider.errorMessage!,
        actionLabel: 'Retry',
        onAction: provider.loadOffers,
      );
    }

    final offers = provider.filteredOffers;
    if (offers.isEmpty) {
      return OffersStateView(
        icon: Icons.search_off_outlined,
        title: 'No offers available',
        subtitle: provider.hasActiveFilters
            ? 'Try adjusting your search or filter selections.'
            : 'Check back later for new supermarket promotions.',
        actionLabel: provider.hasActiveFilters ? 'Clear Filters' : null,
        onAction: provider.hasActiveFilters
            ? () => _clearAllFilters(provider)
            : null,
      );
    }

    return RefreshIndicator(
      onRefresh: provider.loadOffers,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final crossAxisCount = width >= 950 ? 3 : (width >= 600 ? 2 : 1);

          if (crossAxisCount == 1) {
            return ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              itemCount: offers.length,
              separatorBuilder: (_, _) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final offer = offers[index];
                return OfferCard(
                  offer: offer,
                  onTap: () => _openDetails(offer),
                );
              },
            );
          }

          return GridView.builder(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            itemCount: offers.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              mainAxisExtent: 318,
            ),
            itemBuilder: (context, index) {
              final offer = offers[index];
              return OfferCard(
                offer: offer,
                onTap: () => _openDetails(offer),
              );
            },
          );
        },
      ),
    );
  }
}

class _SearchAndFilterBar extends StatelessWidget {
  final OffersProvider provider;
  final TextEditingController searchController;

  const _SearchAndFilterBar({
    required this.provider,
    required this.searchController,
  });

  @override
  Widget build(BuildContext context) {
    final offerCount = provider.filteredOffers.length;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextField(
            controller: searchController,
            onChanged: provider.setSearchQuery,
            decoration: InputDecoration(
              hintText: 'Search products...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: provider.searchQuery.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      onPressed: () {
                        searchController.clear();
                        provider.setSearchQuery('');
                      },
                    )
                  : null,
              isDense: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          const SizedBox(height: 10),
          _FilterChipRow(
            label: 'Supermarket',
            options: provider.supermarkets,
            selected: provider.selectedSupermarket,
            onSelected: provider.setSupermarket,
          ),
          const SizedBox(height: 6),
          _FilterChipRow(
            label: 'Category',
            options: provider.categories,
            selected: provider.selectedCategory,
            onSelected: provider.setCategory,
          ),
          if (!provider.isLoading && provider.errorMessage == null) ...[
            const SizedBox(height: 6),
            Text(
              '$offerCount ${offerCount == 1 ? 'offer' : 'offers'} found',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Colors.grey.shade700,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _FilterChipRow extends StatelessWidget {
  final String label;
  final List<String> options;
  final String selected;
  final ValueChanged<String> onSelected;

  const _FilterChipRow({
    required this.label,
    required this.options,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: options.length + 1,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          if (index == 0) {
            return Center(
              child: Text(
                '$label:',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            );
          }

          final option = options[index - 1];
          return ChoiceChip(
            label: Text(option),
            selected: option == selected,
            visualDensity: VisualDensity.compact,
            onSelected: (_) => onSelected(option),
          );
        },
      ),
    );
  }
}
