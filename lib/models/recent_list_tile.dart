import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class RecentListTile extends StatelessWidget {
  final String imageAsset;
  final Color backgroundColor;
  final String titleText;
  final String subtitleText;
  final String trailingText;
  final bool extra;
  final String extraText;

  const RecentListTile({
    super.key,
    required this.imageAsset,
    required this.backgroundColor,
    required this.titleText,
    required this.subtitleText,
    this.trailingText = '',
    this.extra = false,
    this.extraText = '',
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Column(
        children: [
          ListTile(
            contentPadding: EdgeInsets.all(0),
            style: ListTileStyle.drawer,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20.px),
            ),
            leading: CircleAvatar(
              backgroundColor: backgroundColor,
              radius: 30,
              child: Image.asset(
                imageAsset,
                width: 13,
                height: 13,
              ),
            ),
            title: Text(
              titleText,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  subtitleText,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 10.px,
                      ),
                ),
                if (extra) Text(extraText) else Container()
              ],
            ),
            trailing: Text(
              " $trailingText",
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontSize: 14.px,
                  ),
            ),
          ),
          Divider(
            color: Color.fromRGBO(225, 225, 225, 1),
            height: 0.5.px,
          ),
        ],
      ),
    );
  }
}
