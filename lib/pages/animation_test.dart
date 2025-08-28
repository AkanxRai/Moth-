import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AnimationTest extends ConsumerStatefulWidget {
  const AnimationTest({super.key});

  @override
  ConsumerState<AnimationTest> createState() => _AnimationTestState();
}

class _AnimationTestState extends ConsumerState<AnimationTest>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
    )..repeat(); // This makes the animation repeat indefinitely.
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Column(
      children: [
        Container(
          color: Colors.transparent,
          child: RotationTransition(
            turns: _controller,
            child: Image.asset('assets/images/moth sec 1.png'),
          ),
        ),
        // Text(userDetails)
      ],
    );
  }
}
