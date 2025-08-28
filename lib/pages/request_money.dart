import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:ui_clone/models/custom_app_bar.dart';
import 'package:ui_clone/widgets/home_section.dart';

class RequestMoney extends StatelessWidget {
  const RequestMoney({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(text: "Request Money", color: Colors.transparent),
      body: HomeSection(
        child: Column(
          children: [
            SizedBox(
              height: 25,
            ),
            GestureDetector(
              onTap: () =>
                  Navigator.of(context).pushNamed('/request_money_moth_users'),
              child: ListTile(
                contentPadding: EdgeInsets.only(left: 10.px),
                tileColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.px),
                ),
                title: Row(
                  children: [
                    Image.asset(
                      "assets/icons/moth_tag_purple.png",
                      width: 65.px,
                      height: 65.px,
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 15.px),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Moth Tag",
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                          Text(
                            "Request money from another Moth user",
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                    color: Color.fromRGBO(108, 108, 112, 1)),
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
            SizedBox(height: 10.px),
            GestureDetector(
              onTap: () =>
                  Navigator.of(context).pushNamed('/custom_link_request'),
              child: ListTile(
                contentPadding: EdgeInsets.only(left: 10.px),
                tileColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.px),
                ),
                title: Row(
                  children: [
                    Image.asset(
                      "assets/icons/moth_tag.png",
                      width: 65.px,
                      height: 65.px,
                    ),
                    Padding(
                      padding: EdgeInsets.only(left: 15.px),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Custom Link",
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                          Text(
                            "Request money via your custom Moth link",
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: Color.fromRGBO(108, 108, 112, 1),
                                    ),
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
