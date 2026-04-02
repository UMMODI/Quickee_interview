import 'package:equatable/equatable.dart';

class PriceState extends Equatable {
  final double price;
  final int inventory;
  final bool isLoading;
  final List<double> chartData;

  const PriceState({
    required this.price,
    required this.inventory,
    required this.isLoading,
    required this.chartData,
  });

  factory PriceState.initial() => const PriceState(
    price: 0,
    inventory: 0,
    isLoading: true,
    chartData: [],
  );

  PriceState copyWith({
    double? price,
    int? inventory,
    bool? isLoading,
    List<double>? chartData,
  }) {
    return PriceState(
      price: price ?? this.price,
      inventory: inventory ?? this.inventory,
      isLoading: isLoading ?? this.isLoading,
      chartData: chartData ?? this.chartData,
    );
  }

  @override
  List<Object> get props => [price, inventory, isLoading, chartData];
}