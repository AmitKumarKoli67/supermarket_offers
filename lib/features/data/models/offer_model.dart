class OfferModel {
  final int id;
  final String productName;
  final String supermarket;
  final String category;
  final double originalPrice;
  final double discountedPrice;
  final int discountPercentage;
  final String imageUrl;
  final String validFrom;
  final String validUntil;
  final String description;

  OfferModel({
    required this.id,
    required this.productName,
    required this.supermarket,
    required this.category,
    required this.originalPrice,
    required this.discountedPrice,
    required this.discountPercentage,
    required this.imageUrl,
    required this.validFrom,
    required this.validUntil,
    required this.description,
  });

  double get savings =>
      (originalPrice - discountedPrice).clamp(0, double.infinity);

  factory OfferModel.fromJson(Map<String, dynamic> json) {
    return OfferModel(
      id: (json['id'] as num).toInt(),
      productName: json['productName'] as String,
      supermarket: json['supermarket'] as String,
      category: json['category'] as String,
      originalPrice: (json['originalPrice'] as num).toDouble(),
      discountedPrice: (json['discountedPrice'] as num).toDouble(),
      discountPercentage: (json['discountPercentage'] as num).toInt(),
      imageUrl: json['imageUrl'] as String,
      validFrom: json['validFrom'] as String,
      validUntil: json['validUntil'] as String,
      description: json['description'] as String,
    );
  }
}
