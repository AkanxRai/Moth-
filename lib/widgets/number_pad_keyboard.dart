import 'package:flutter/material.dart';

class NumberPadKeyboard extends StatelessWidget {
  final Function(int) addDigit;
  final Function backspace;

  const NumberPadKeyboard({
    super.key,
    required this.addDigit,
    required this.backspace,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 20.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildNumberButton(1),
              _buildNumberButton(2),
              _buildNumberButton(3),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildNumberButton(4),
              _buildNumberButton(5),
              _buildNumberButton(6),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildNumberButton(7),
              _buildNumberButton(8),
              _buildNumberButton(9),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildBackspaceButton(),
              _buildNumberButton(0),
              _buildScanButton(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildNumberButton(int number) {
    return TextButton(
      onPressed: () => addDigit(number),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Text(
          number.toString(),
          style: TextStyle(
              color: Colors.black, fontSize: 40.0, fontWeight: FontWeight.w300),
        ),
      ),
    );
  }

  Widget _buildBackspaceButton() {
    return TextButton(
        onPressed: () => backspace(),
        child: Image.asset("assets/icons/scan.png"));
  }

  Widget _buildScanButton() {
    return TextButton(
        onPressed: () => backspace(),
        child: Image.asset("assets/icons/coolicon.png"));
  }
}
