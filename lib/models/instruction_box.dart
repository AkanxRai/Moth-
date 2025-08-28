import 'package:flutter/material.dart';

class InstructionBox extends StatelessWidget {
  final String text;
  final bool lavender;
  final bool done;
  const InstructionBox(
      {super.key, required this.text, this.lavender = true, this.done = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: done
              ? Colors.greenAccent
              : lavender
                  ? Color.fromRGBO(238, 221, 252, 1)
                  : Color.fromRGBO(242, 240, 224, 1),
          borderRadius: BorderRadius.circular(25)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        child: Text(
          text,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 10),
        ),
      ),
    );
  }
}
