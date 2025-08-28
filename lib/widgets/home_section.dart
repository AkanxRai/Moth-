import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class HomeSection extends StatelessWidget {
  const HomeSection({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.px),
      child: child,
    );
  }
}
