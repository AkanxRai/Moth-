import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class QuickActions extends StatelessWidget {
  final AssetImage icon;
  final String label;
  final Color color;
  final double rotationAngle;
  final bool border;
  final VoidCallback onTap;
  const QuickActions({
    super.key,
    required this.icon,
    required this.label,
    required this.color,
    this.rotationAngle = 0.0,
    this.border = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        elevation: 0,
        color: color,
        child: Container(
          decoration: border
              ? BoxDecoration(
                  borderRadius: BorderRadius.circular(13.px),
                  border: Border.all(color: Colors.black))
              : BoxDecoration(borderRadius: BorderRadius.circular(13.px)),
          width: 78.84.px,
          height: 78.84.px,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Transform.rotate(
                angle: rotationAngle,
                child: Image(
                  image: icon,
                  width: 24.px,
                  height: 24.px,
                ),
              ),
              SizedBox(height: 6),
              Text(
                label,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      fontSize: 10.px,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
