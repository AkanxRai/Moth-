import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:ui_clone/models/custom_app_bar.dart';
import 'package:ui_clone/widgets/home_section.dart';

class Notification extends StatelessWidget {
  const Notification({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Color> colors = [
      Color.fromRGBO(238, 221, 252, 1),
      Color.fromRGBO(242, 240, 224, 1),
      Color.fromRGBO(193, 232, 235, 1),
    ];
    return Scaffold(
      appBar: CustomAppBar(text: "Notification", color: Colors.transparent),
      body: SingleChildScrollView(
        child: HomeSection(
            child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 39),
            CustomContainer(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Today",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: Color.fromRGBO(108, 108, 112, 1)),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    NotifListTile(
                      backgroundColor: colors[0],
                      titleText: "Amara Ayana requested \$500",
                      subtitleText: "July 06 at 8:00pm",
                      extra: false,
                    ),
                    Padding(
                      padding: const EdgeInsets.only(top: 10, bottom: 15),
                      child: Divider(
                        color: Color.fromRGBO(225, 225, 225, 1),
                        height: 0.5.px,
                      ),
                    ),
                    NotifListTile(
                      backgroundColor: colors[0],
                      titleText: "Moth Finance",
                      subtitleText: "July 06 at 8:00pm",
                      extraText:
                          "Mastercard funding is back online. You can now carry out any transaction using your Moth finance debit cards.",
                      extra: true,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      child: Divider(
                        color: Color.fromRGBO(225, 225, 225, 1),
                        height: 0.5.px,
                      ),
                    ),
                    NotifListTile(
                      backgroundColor: colors[0],
                      titleText: "Moth Finance",
                      subtitleText: "July 06 at 8:00pm",
                      extraText:
                          "Mastercard funding is back online. You can now carry out any transaction using your Moth finance debit cards.",
                      extra: true,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 15),
            CustomContainer(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Yesterday",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: Color.fromRGBO(108, 108, 112, 1)),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    NotifListTile(
                      backgroundColor: colors[1],
                      titleText: "Moth Finance",
                      subtitleText: "July 06 at 8:00pm",
                      extraText:
                          "Mastercard funding is back online. You can now carry out any transaction using your Moth finance debit cards.",
                      extra: true,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      child: Divider(
                        color: Color.fromRGBO(225, 225, 225, 1),
                        height: 0.5.px,
                      ),
                    ),
                    NotifListTile(
                      backgroundColor: colors[1],
                      titleText: "Moth Finance",
                      subtitleText: "July 06 at 8:00pm",
                      extraText:
                          "Mastercard funding is back online. You can now carry out any transaction using your Moth finance debit cards.",
                      extra: true,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 15),
            CustomContainer(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "July 31, 2023",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: Color.fromRGBO(108, 108, 112, 1)),
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    NotifListTile(
                      backgroundColor: colors[2],
                      titleText: "Moth Finance",
                      subtitleText: "July 06 at 8:00pm",
                      extraText:
                          "Mastercard funding is back online. You can now carry out any transaction using your Moth finance debit cards.",
                      extra: true,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      child: Divider(
                        color: Color.fromRGBO(225, 225, 225, 1),
                        height: 0.5.px,
                      ),
                    ),
                    NotifListTile(
                      backgroundColor: colors[2],
                      titleText: "Moth Finance",
                      subtitleText: "July 06 at 8:00pm",
                      extraText:
                          "Mastercard funding is back online. You can now carry out any transaction using your Moth finance debit cards.",
                      extra: true,
                    ),
                  ],
                ),
              ),
            )
          ],
        )),
      ),
    );
  }
}

class CustomContainer extends StatelessWidget {
  final Widget child;
  const CustomContainer({super.key, required this.child});
  @override
  Widget build(BuildContext context) {
    return Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(13),
        ),
        child: HomeSection(child: child));
  }
}

class NotifListTile extends StatelessWidget {
  final Color backgroundColor;
  final String titleText;
  final String subtitleText;
  final String trailingText;
  final bool extra;
  final String extraText;

  const NotifListTile({
    super.key,
    required this.backgroundColor,
    required this.titleText,
    required this.subtitleText,
    this.trailingText = '',
    this.extra = false,
    this.extraText = '',
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/notif_detail'),
      child: SizedBox(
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
                radius: 25,
                child: Image.asset(
                  "assets/icons/notif_icon.png",
                  width: 30,
                  height: 30,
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
                  if (extra)
                    Text(
                      extraText,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      style: Theme.of(context).textTheme.bodyMedium,
                    )
                  else
                    SizedBox(),
                  Text(
                    subtitleText,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 10.px,
                        ),
                  ),
                ],
              ),
              trailing: Text(
                " $trailingText",
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontSize: 14.px,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
