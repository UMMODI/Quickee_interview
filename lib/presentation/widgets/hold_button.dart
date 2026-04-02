import 'package:flutter/material.dart';

class HoldToSecureButton extends StatefulWidget {
  const HoldToSecureButton({super.key});

  @override
  State<HoldToSecureButton> createState() => _HoldToSecureButtonState();
}

class _HoldToSecureButtonState extends State<HoldToSecureButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  ButtonState _state = ButtonState.idle;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    _controller.addStatusListener((status) async {
      if (status == AnimationStatus.completed) {
        setState(() => _state = ButtonState.loading);

        await Future.delayed(const Duration(seconds: 1));

        setState(() => _state = ButtonState.success);
      }
    });
  }

  void _onHoldStart() {
    if (_state != ButtonState.idle) return;

    setState(() => _state = ButtonState.holding);
    _controller.forward();
  }

  void _onHoldEnd() {
    if (_state == ButtonState.holding) {
      _controller.reset();
      setState(() => _state = ButtonState.idle);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onLongPressStart: (_) => _onHoldStart(),
      onLongPressEnd: (_) => _onHoldEnd(),
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return Stack(
            alignment: Alignment.center,
            children: [
              // 🔘 Progress Ring
              SizedBox(
                width: 80,
                height: 80,
                child: CircularProgressIndicator(
                  value: _state == ButtonState.holding
                      ? _controller.value
                      : 0,
                  strokeWidth: 4,
                  backgroundColor: Colors.grey.shade800,
                  valueColor: const AlwaysStoppedAnimation(Colors.greenAccent),
                ),
              ),

              // 🎯 Button Content
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: _buildChild(),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildChild() {
    switch (_state) {
      case ButtonState.idle:
        return _buildButton("Hold to Secure", key: const ValueKey(1));

      case ButtonState.holding:
        return _buildButton("Holding...", key: const ValueKey(2));

      case ButtonState.loading:
        return const SizedBox(
          key: ValueKey(3),
          width: 40,
          height: 40,
          child: CircularProgressIndicator(strokeWidth: 2),
        );

      case ButtonState.success:
        return const Icon(
          Icons.check_circle,
          key: ValueKey(4),
          color: Colors.greenAccent,
          size: 40,
        );
    }
  }

  Widget _buildButton(String text, {required Key key}) {
    return Container(
      key: key,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.greenAccent),
      ),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white),
      ),
    );
  }
}

enum ButtonState {
  idle,
  holding,
  loading,
  success,
}