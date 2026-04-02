sealed class PriceEvent {}

final class StartPriceStream extends PriceEvent {}

final class LoadInitialData extends PriceEvent {}