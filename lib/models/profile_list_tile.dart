import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class ProfileListTile extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Icon trailingIcon;
  final Color color;
  final dynamic profile;
  final VoidCallback onTap;

  const ProfileListTile({
    super.key,
    required this.title,
    this.subtitle,
    required this.trailingIcon,
    required this.color,
    required this.profile,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 10.px),
        horizontalTitleGap: 7.px,
        minTileHeight: 75,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.px),
        ),
        tileColor: Colors.white,
        leading: CircleAvatar(
          backgroundColor: color,
          radius: 30,
          child: profile,
        ),
        title: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              if (subtitle != null) ...[
                SizedBox(height: 2),
                Text(
                  subtitle!,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 10.px,
                      ),
                ),
              ],
            ],
          ),
        ),
        trailing: trailingIcon,
      ),
    );
  }
}
