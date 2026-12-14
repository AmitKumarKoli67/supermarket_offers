import 'package:flutter/foundation.dart';
import 'package:supermarket_offers/features/data/models/offer_model.dart';
import 'package:supermarket_offers/features/offers/data/repositories/offers_repository.dart';

/// Holds the offers list, loading/error states, and search/filter criteria.
class OffersProvider extends ChangeNotifier {
  final OffersRepository repository;

  OffersProvider({required this.repository});

  List<OfferModel> _allOffers = [];
  bool _isLoading = false;
  String? _errorMessage;
  String _searchQuery = '';
  String _selectedSupermarket = 'All';
  String _selectedCategory = 'All';

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String get searchQuery => _searchQuery;
  String get selectedSupermarket => _selectedSupermarket;
  String get selectedCategory => _selectedCategory;

  bool get hasActiveFilters =>
      _searchQuery.trim().isNotEmpty ||
      _selectedSupermarket != 'All' ||
      _selectedCategory != 'All';

  List<String> get supermarkets {
    final names = _allOffers.map((offer) => offer.supermarket).toSet().toList()
      ..sort();
    return ['All', ...names];
  }

  List<String> get categories {
    final names = _allOffers.map((offer) => offer.category).toSet().toList()
      ..sort();
    return ['All', ...names];
  }

  List<OfferModel> get filteredOffers {
    final query = _searchQuery.trim().toLowerCase();

    return _allOffers.where((offer) {
      final matchesSearch =
          query.isEmpty || offer.productName.toLowerCase().contains(query);
      final matchesSupermarket =
          _selectedSupermarket == 'All' ||
          offer.supermarket == _selectedSupermarket;
      final matchesCategory =
          _selectedCategory == 'All' || offer.category == _selectedCategory;

      return matchesSearch && matchesSupermarket && matchesCategory;
    }).toList();
  }

  Future<void> loadOffers() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _allOffers = await repository.getOffers();
    } catch (e) {
      _errorMessage = 'Could not load offers. Please try again.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void setSearchQuery(String query) {
    if (_searchQuery == query) return;
    _searchQuery = query;
    notifyListeners();
  }

  void setSupermarket(String supermarket) {
    if (_selectedSupermarket == supermarket) return;
    _selectedSupermarket = supermarket;
    notifyListeners();
  }

  void setCategory(String category) {
    if (_selectedCategory == category) return;
    _selectedCategory = category;
    notifyListeners();
  }

  void clearFilters() {
    _searchQuery = '';
    _selectedSupermarket = 'All';
    _selectedCategory = 'All';
    notifyListeners();
  }
}
