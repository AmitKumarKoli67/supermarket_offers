import 'package:supermarket_offers/features/data/models/offer_model.dart';
import 'package:supermarket_offers/features/offers/data/datasources/offers_local_data_source.dart';

class OffersRepository {
  final OffersLocalDataSource localDataSource;

  OffersRepository({
    required this.localDataSource,
  });

  Future<List<OfferModel>> getOffers() async {
    return await localDataSource.getOffers();
  }
}