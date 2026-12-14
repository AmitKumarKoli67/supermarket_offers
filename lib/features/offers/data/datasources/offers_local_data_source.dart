import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:supermarket_offers/features/data/models/offer_model.dart';

class OffersLocalDataSource {
  final String assetPath;

  OffersLocalDataSource({this.assetPath = 'assets/data/offers.json'});

  Future<List<OfferModel>> getOffers() async {
    // Read local JSON file from app assets
    final response = await rootBundle.loadString(assetPath);

    // Decode JSON string into Dart list
    final data = jsonDecode(response);
    if (data is! List) {
      throw const FormatException('Expected a JSON array of offers.');
    }

    // Map each JSON object into an OfferModel
    return data
        .map((item) => OfferModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
