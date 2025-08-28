import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class ContactListTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final String trailingText;
  final Color color;
  final dynamic profile;

  const ContactListTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.trailingText,
    required this.color,
    required this.profile,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
        contentPadding: EdgeInsets.symmetric(horizontal: 10.px),
        horizontalTitleGap: 7.px,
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
              SizedBox(height: 2),
              Text(
                subtitle,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 10.px,
                    ),
              ),
            ],
          ),
        ),
        trailing: Text(
          trailingText,
          style:
              Theme.of(context).textTheme.bodyLarge?.copyWith(fontSize: 14.px),
        ));
  }
}
