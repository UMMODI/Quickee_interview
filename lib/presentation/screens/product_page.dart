import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:quickee_app/presentation/bloc/price_bloc.dart';
import 'package:quickee_app/presentation/bloc/price_state.dart';
import 'package:quickee_app/presentation/widgets/chart_widget.dart';
import 'package:quickee_app/presentation/widgets/hold_button.dart';

class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text("Luxury Drop"),
        backgroundColor: Colors.black,
      ),
      body: Center(
        child: BlocBuilder<PriceBloc, PriceState>(
          buildWhen: (prev, curr) =>
          prev.price != curr.price ||
              prev.inventory != curr.inventory,
          builder: (context, state) {
            if (state.isLoading) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
               /* AnimatedSwitcher(
                  duration: const Duration(milliseconds: 500),
                  transitionBuilder: (child, animation) {
                    return FadeTransition(
                      opacity: animation,
                      child: ScaleTransition(
                        scale: animation,
                        child: child,
                      ),
                    );
                  },
                  child:
                ),*/
                Text(
                  "₹${state.price.toStringAsFixed(2)}",
                  key: ValueKey(state.price),
                  style: const TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 16),
                BlocBuilder<PriceBloc, PriceState>(
                  buildWhen: (prev, curr) =>
                  prev.chartData != curr.chartData,
                  builder: (_, state) {
                    return RepaintBoundary(
                      child: ChartWidget(data: state.chartData),
                    );
                  },
                ),

                const SizedBox(height: 40),

                const HoldToSecureButton(),
              ],
            );
          },
        ),
      ),
    );
  }
}