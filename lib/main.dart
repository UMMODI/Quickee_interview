import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'data/repositories/price_repository.dart';
import 'presentation/bloc/price_bloc.dart';
import 'presentation/bloc/price_event.dart';
import 'presentation/screens/product_page.dart';

void main() {
  runApp(const LuxuryApp());
}

class LuxuryApp extends StatelessWidget {
  const LuxuryApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      showPerformanceOverlay: true,

      theme: ThemeData.dark(),

      home: BlocProvider(
        create: (_) => PriceBloc(PriceRepository())
          ..add(LoadInitialData())
          ..add(StartPriceStream()),
        child: const ProductPage(),
      ),
    );
  }
}