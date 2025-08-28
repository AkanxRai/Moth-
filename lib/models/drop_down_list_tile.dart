import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class DropDownListTile extends StatelessWidget {
  final String imagePath;
  final String currency;
  final String amount;

  const DropDownListTile({
    super.key,
    required this.imagePath,
    required this.currency,
    required this.amount,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            imagePath,
            width: 24.px,
            height: 24.px,
          ),
          Padding(
            padding: EdgeInsets.only(left: 8.px),
            child: Text(
              currency,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 19),
            child: const VerticalDivider(),
          ),
          Text(
            amount,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
      trailing: Icon(
        Icons.keyboard_arrow_down_rounded,
      ),
      shape: RoundedRectangleBorder(
        side: BorderSide(
          color: Color.fromARGB(255, 225, 225, 225),
        ),
        borderRadius: BorderRadius.circular(8.px),
      ),
    );
  }
}
