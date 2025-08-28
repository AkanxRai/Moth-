import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class BlackTextButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color color;
  final bool goBackHome;
  final int height;

  const BlackTextButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.color = Colors.black,
    this.goBackHome = false,
    this.height = 60,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height.px,
      width: double.infinity,
      child: FloatingActionButton.extended(
        elevation: 0,
        backgroundColor: color,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.px),
          side: BorderSide(
            color: Colors.black,
            width: 0.5,
          ),
        ),
        onPressed: goBackHome
            ? () {
                Navigator.of(context).pushNamedAndRemoveUntil(
                    '/home', (Route<dynamic> route) => false);
              }
            : onPressed,
        label: Text(
          text,
          style: TextStyle(
              color: (color == Colors.black ||
                      color == Color.fromRGBO(0, 122, 255, 1))
                  ? Colors.white
                  : Colors.black,
              fontSize: 17.px,
              fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
