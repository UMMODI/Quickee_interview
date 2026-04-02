import 'dart:async';
import 'dart:math';
import '../models/price_model.dart';

class PriceRepository {
  Stream<PriceModel> getPriceStream() {
    return Stream.periodic(const Duration(milliseconds: 800), (count) {
      return PriceModel(
        price: 1000 + Random().nextInt(500).toDouble(),
        inventory: max(0, 50 - count),
      );
    });
  }
}