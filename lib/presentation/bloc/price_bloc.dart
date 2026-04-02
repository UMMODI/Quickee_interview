import 'dart:async';
import 'dart:isolate';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/price_repository.dart';
import 'price_event.dart';
import 'price_state.dart';
import '../../core/isolate/parser.dart';
import '../../core/utils/data_generator.dart';

class PriceBloc extends Bloc<PriceEvent, PriceState> {
  final PriceRepository repository;

  PriceBloc(this.repository) : super(PriceState.initial()) {
    on<StartPriceStream>(_onStartStream);
    on<LoadInitialData>(_onLoadInitialData);
  }

  Future<void> _onStartStream(
      StartPriceStream event,
      Emitter<PriceState> emit,
      ) async {
    await emit.forEach(
      repository.getPriceStream(),
      onData: (model) {

        final updatedList = List<double>.from(state.chartData)
          ..add(model.price);


        if (updatedList.length > 100) {
          updatedList.removeAt(0);
        }

        return state.copyWith(
          price: model.price,
          inventory: model.inventory,
          chartData: updatedList,
        );
      },
    );
  }

  Future<void> _onLoadInitialData(
      LoadInitialData event,
      Emitter<PriceState> emit,
      ) async {
    emit(state.copyWith(isLoading: true));

    final largeJson = generateLargeJson();

    final parsedData = await Isolate.run(() {
      return parseLargeJson(largeJson);
    });

    final optimized = parsedData.take(100).toList();

    emit(state.copyWith(
      isLoading: false,
      chartData: optimized,
    ));
  }
}