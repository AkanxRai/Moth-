import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_clone/models/custom_app_bar.dart';
import 'package:ui_clone/models/custom_cupertino_alert_dialog.dart';
import 'package:ui_clone/models/go_back_home.dart';
import 'package:ui_clone/models/profile_image_circle_avatar.dart';
import 'package:ui_clone/providers/user_provider.dart';
import 'package:ui_clone/widgets/home_section.dart';

class CustomLinkRequest extends ConsumerStatefulWidget {
  const CustomLinkRequest({super.key});

  @override
  ConsumerState<CustomLinkRequest> createState() => _CustomLinkRequestState();
}

class _CustomLinkRequestState extends ConsumerState<CustomLinkRequest> {
  @override
  void initState() {
    super.initState();
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid != null) {
      Future.microtask(() => ref.read(userProvider.notifier).fetchUser(uid));
    }
  }

  @override
  Widget build(BuildContext context) {
    final name = ref.watch(userProvider).firstName;

    return Scaffold(
      appBar: CustomAppBar(text: "Request Money", color: Colors.transparent),
      body: Column(
        children: [
          SizedBox(height: 49),
          Text(
            "Get paid via a link",
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(fontWeight: FontWeight.w600),
          ),
          Text("Share your link to get paid by anyone",
              style: Theme.of(context).textTheme.bodySmall),
          SizedBox(height: 27),
          HomeSection(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(13),
              ),
              width: double.infinity,
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 29),
                child: Center(
                  child: Column(
                    children: [
                      ProfileImageCircleAvatar(radius: 30),
                      Text(name.toString()),
                      Text("@${name.toString()}"),
                      SizedBox(height: 17),
                      TextButton.icon(
                        icon: Icon(
                          CupertinoIcons.doc_on_doc,
                          color: Colors.black,
                        ),
                        iconAlignment: IconAlignment.end,
                        style: ButtonStyle(
                          backgroundColor: WidgetStatePropertyAll(
                            Color.fromRGBO(225, 225, 225, 1),
                          ),
                        ),
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) {
                              return CustomCupertinoAlertDialog(
                                title: 'Successful',
                                content: 'Payment link copied',
                                onPressed: () {
                                  goBackHome(context);
                                },
                              );
                            },
                          );
                        },
                        label: Text(
                          "https://moth.me/math",
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: Colors.black,
                                  ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
