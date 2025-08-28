import 'package:flutter/material.dart';

class CustomAppBarWithShare extends StatelessWidget implements PreferredSizeWidget {
  final String text;
  final Color color;
  final String? trailingIcon;
  final double height;
  final bool popIcon;
  final bool push;
  final VoidCallback onTap;

  const CustomAppBarWithShare({
    super.key,
    required this.text,
    required this.color,
    this.trailingIcon,
    this.height = kToolbarHeight,
    this.popIcon = true,
    this.push = false,
    required this.onTap,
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
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 27),
            child: GestureDetector(
              onTap: onTap,
              child: Image.asset(
                trailingIcon!,
                width: 18,
                height: 18,
              ),
            ),
          )
        ]);
  }

  @override
  Size get preferredSize => Size.fromHeight(height);
}
