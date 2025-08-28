import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String text;
  final Color color;
  final String? trailingIcon;
  final double height;
  final bool popIcon;
  final bool push;

  const CustomAppBar({
    super.key,
    required this.text,
    required this.color,
    this.trailingIcon,
    this.height = kToolbarHeight,
    this.popIcon = true,
    this.push = false,
  });


  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: color,
      title: Text(
        text,
        style: Theme.of(context).textTheme.titleMedium,
      ),
      leading: popIcon
          ? GestureDetector(
              onTap: () {
                push
                    ? Navigator.pushNamed(context, '/splash_screen')
                    : Navigator.pop(context);
              },
              child: Icon(Icons.arrow_back_ios_new_rounded),
            )
          : null,
      automaticallyImplyLeading: false,
      actions: trailingIcon != null
          ? [
              Padding(
                padding: const EdgeInsets.only(right: 27),
                child: Image.asset(
                  trailingIcon!,
                  width: 18,
                  height: 18,
                ),
              )
            ]
          : null,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height);
}
