import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supermarket_offers/features/offers/data/datasources/offers_local_data_source.dart';
import 'package:supermarket_offers/features/offers/data/repositories/offers_repository.dart';
import 'package:supermarket_offers/features/offers/presentation/provider/offers_provider.dart';
import 'package:supermarket_offers/features/offers/presentation/screens/offers_list_screen.dart';

void main() {
  runApp(const SupermarketOffersApp());
}

class SupermarketOffersApp extends StatelessWidget {
  const SupermarketOffersApp({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = OffersRepository(
      localDataSource: OffersLocalDataSource(),
    );

    return ChangeNotifierProvider(
      create: (_) => OffersProvider(repository: repository)..loadOffers(),
      child: MaterialApp(
        title: 'Supermarket Offers',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
          useMaterial3: true,
        ),
        home: const OffersListScreen(),
      ),
    );
  }
}
