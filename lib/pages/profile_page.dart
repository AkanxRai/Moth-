import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_clone/models/custom_app_bar.dart';
import 'package:ui_clone/models/custom_switch.dart';
import 'package:ui_clone/models/profile_image_circle_avatar.dart';
import 'package:ui_clone/models/profile_list_tile.dart';
import 'package:ui_clone/pages/animation_test.dart';
import 'package:ui_clone/pages/sign_in.dart';
import 'package:ui_clone/providers/user_provider.dart';
import 'package:ui_clone/widgets/custom_bottom_nav_bar.dart';
import 'package:ui_clone/widgets/home_section.dart';

class ProfilePage extends ConsumerStatefulWidget {
  const ProfilePage({
    super.key,
  });

  @override
  ConsumerState<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends ConsumerState<ProfilePage> {
  bool _isSwitchedID = false;
  bool _isDarkMode = false;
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
    return Scaffold(
      appBar: CustomAppBar(
        text: "Profile",
        color: Colors.transparent,
        popIcon: false,
      ),
      bottomNavigationBar: const CustomBottomNavBar(currentPage: 3),
      body: HomeSection(
        child: Column(
          children: [
            SizedBox(height: 30),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(13),
              ),
              child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14.5, vertical: 15),
                  child: Consumer(
                    builder: (context, ref, child) {
                      final name = ref.watch(userProvider).firstName;

                      return Column(
                        children: [
                          ProfileImageCircleAvatar(radius: 50),
                          SizedBox(height: 10),

                          Text(name.toString()),
                          Text("@${name.toString()}"),

                          // Text(profileDetails.name),
                          // Text("@${profileDetails.name}"),
                          Divider(),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text("Enable Finger Print/Face ID",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(fontWeight: FontWeight.w600)),
                              CustomSwitch(
                                value: _isSwitchedID,
                                onChanged: (bool newValue) {
                                  setState(() {
                                    _isSwitchedID = newValue;
                                  });
                                },
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                "Enable dark mode",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(fontWeight: FontWeight.w600),
                              ),
                              CustomSwitch(
                                value: _isDarkMode,
                                onChanged: (bool newValue) {
                                  setState(() {
                                    _isDarkMode = newValue;
                                  });
                                },
                              ),
                            ],
                          )
                        ],
                      );
                    },
                  )),
            ),
            SizedBox(height: 38),
            ProfileListTile(
              onTap: () => Navigator.pushNamed(context, "/edit_profile"),
              title: "Edit profile",
              subtitle: "Have any issue? Reach out to our team",
              trailingIcon: Icon(Icons.arrow_forward_ios_rounded),
              color: Colors.white,
              profile: Image.asset("assets/icons/edit_profile.png"),
            ),
            SizedBox(height: 10),
            ProfileListTile(
              onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => AnimationTest())),
              title: "Help Centre",
              subtitle: "Have any issue? Reach out to our team",
              trailingIcon: Icon(Icons.arrow_forward_ios_rounded),
              color: Colors.white,
              profile: Image.asset("assets/icons/help_centre.png"),
            ),
            SizedBox(height: 10),
            ProfileListTile(
              onTap: () async {
                await FirebaseAuth.instance.signOut();
                Navigator.pushReplacementNamed(context, '/sign_in');
              },
              title: "Security",
              trailingIcon: Icon(Icons.arrow_forward_ios_rounded),
              color: Colors.white,
              profile: Image.asset("assets/icons/security.png"),
            ),
            SizedBox(height: 10),
            ProfileListTile(
              onTap: () => Navigator.pushNamed(context, "/faq"),
              title: "FAQS",
              trailingIcon: Icon(Icons.arrow_forward_ios_rounded),
              color: Colors.white,
              profile: Image.asset("assets/icons/help_centre.png"),
            ),
            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
