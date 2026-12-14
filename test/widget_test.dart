import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:supermarket_offers/features/data/models/offer_model.dart';
import 'package:supermarket_offers/features/offers/data/datasources/offers_local_data_source.dart';
import 'package:supermarket_offers/features/offers/data/repositories/offers_repository.dart';
import 'package:supermarket_offers/features/offers/presentation/provider/offers_provider.dart';
import 'package:supermarket_offers/features/offers/presentation/screens/offers_list_screen.dart';
import 'package:supermarket_offers/main.dart';

class _FakeOffersRepository extends OffersRepository {
  final List<OfferModel> offers;
  final bool shouldFail;

  _FakeOffersRepository({
    required this.offers,
    this.shouldFail = false,
  }) : super(localDataSource: OffersLocalDataSource());

  @override
  Future<List<OfferModel>> getOffers() async {
    if (shouldFail) {
      throw Exception('Failed to load');
    }
    return offers;
  }
}

void main() {
  final sampleOffers = [
    OfferModel(
      id: 1,
      productName: 'Fresh Orange Juice',
      supermarket: 'SuperMart',
      category: 'Beverages',
      originalPrice: 3.99,
      discountedPrice: 2.49,
      discountPercentage: 38,
      imageUrl: 'https://example.com/juice.jpg',
      validFrom: '2026-12-01',
      validUntil: '2026-12-20',
      description: 'Fresh orange juice, 1 litre.',
    ),
    OfferModel(
      id: 2,
      productName: 'Cheddar Cheese',
      supermarket: 'FreshStore',
      category: 'Dairy',
      originalPrice: 6.99,
      discountedPrice: 4.99,
      discountPercentage: 29,
      imageUrl: 'https://example.com/cheese.jpg',
      validFrom: '2026-12-04',
      validUntil: '2026-12-21',
      description: 'Premium cheddar cheese, 200 grams.',
    ),
  ];

  test('OffersProvider filters by search, supermarket, and category', () async {
    final provider = OffersProvider(
      repository: _FakeOffersRepository(offers: sampleOffers),
    );

    await provider.loadOffers();
    expect(provider.filteredOffers.length, 2);

    provider.setSearchQuery('orange');
    expect(provider.filteredOffers.length, 1);
    expect(provider.filteredOffers.first.productName, 'Fresh Orange Juice');

    provider.clearFilters();
    provider.setSupermarket('FreshStore');
    expect(provider.filteredOffers.length, 1);
    expect(provider.filteredOffers.first.productName, 'Cheddar Cheese');

    provider.setCategory('Beverages');
    expect(provider.filteredOffers, isEmpty);
  });

  test('OffersProvider sets errorMessage when loading fails', () async {
    final provider = OffersProvider(
      repository: _FakeOffersRepository(offers: [], shouldFail: true),
    );

    await provider.loadOffers();
    expect(provider.errorMessage, isNotNull);
    expect(provider.filteredOffers, isEmpty);
  });

  testWidgets('App loads local JSON offers and navigates to details', (
    tester,
  ) async {
    await tester.pumpWidget(const SupermarketOffersApp());
    await tester.pumpAndSettle();

    expect(find.text('Supermarket Offers'), findsOneWidget);
    expect(find.text('Fresh Orange Juice'), findsOneWidget);
    expect(find.text('10 offers found'), findsOneWidget);

    await tester.tap(find.text('Fresh Orange Juice'));
    await tester.pumpAndSettle();

    expect(find.text('Offer Details'), findsOneWidget);
    expect(find.text('2026-12-01 to 2026-12-31'), findsOneWidget);
  });

  testWidgets('Shows empty state and clear filters when no match', (
    tester,
  ) async {
    final provider = OffersProvider(
      repository: _FakeOffersRepository(offers: sampleOffers),
    );
    await provider.loadOffers();

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: provider,
        child: const MaterialApp(home: OffersListScreen()),
      ),
    );

    await tester.enterText(find.byType(TextField), 'NonExistentProduct');
    await tester.pump();

    expect(find.text('No offers available'), findsOneWidget);
    expect(find.text('Clear Filters'), findsOneWidget);

    await tester.tap(find.text('Clear Filters'));
    await tester.pump();

    expect(find.text('Fresh Orange Juice'), findsOneWidget);
    expect(find.text('Cheddar Cheese'), findsOneWidget);
  });
}
