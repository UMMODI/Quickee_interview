class PriceModel {
  final double price;
  final int inventory;

  const PriceModel({
    required this.price,
    required this.inventory,
  });

  factory PriceModel.fromJson(Map<String, dynamic> json) {
    return PriceModel(
      price: (json['price'] as num).toDouble(),
      inventory: json['inventory'] as int,
    );
  }
}