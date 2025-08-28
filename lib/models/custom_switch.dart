import 'package:flutter/material.dart';

class CustomSwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const CustomSwitch({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Switch(
      activeTrackColor: Colors.green,
      inactiveTrackColor: Color.fromRGBO(120, 120, 128, 0.16),
      value: value,
      trackOutlineWidth: WidgetStatePropertyAll(0),
      trackOutlineColor:
          WidgetStatePropertyAll(Color.fromRGBO(120, 120, 128, 0.16)),
      onChanged: onChanged,
      thumbColor: WidgetStatePropertyAll(Colors.white),
      thumbIcon: WidgetStateProperty.resolveWith<Icon>(
        (Set<WidgetState> states) {
          if (states
              .containsAll([WidgetState.disabled, WidgetState.selected])) {
            return const Icon(Icons.circle, color: Colors.red, size: 24);
          }

          if (states.contains(WidgetState.disabled)) {
            return const Icon(Icons.circle, color: Colors.blue, size: 24);
          }

          if (states.contains(WidgetState.selected)) {
            return const Icon(Icons.circle, color: Colors.white, size: 24);
          }

          return const Icon(Icons.circle, color: Colors.white, size: 24);
        },
      ),
    );
  }
}
