import 'dart:io';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ui_clone/providers/profile_image_provider.dart';
import 'package:ui_clone/providers/user_provider.dart';

class ProfileImageCircleAvatar extends ConsumerStatefulWidget {
  final double radius;
  final XFile? image;

  const ProfileImageCircleAvatar({
    super.key,
    required this.radius,
    this.image,
  });

  @override
  ConsumerState<ProfileImageCircleAvatar> createState() =>
      _ProfileImageCircleAvatarState();
}

class _ProfileImageCircleAvatarState
    extends ConsumerState<ProfileImageCircleAvatar> {
  @override
  void initState() {
    super.initState();
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid != null) {
      Future.microtask(() => ref.read(userProvider.notifier).fetchUser(uid));
    }
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    final XFile? profileImage = widget.image ?? ref.watch(profileImageProvider);
    final name = ref.watch(userProvider).firstName;

    return CircleAvatar(
      backgroundColor: Colors.blue,
      radius: widget.radius,
      backgroundImage:
          profileImage != null ? FileImage(File(profileImage.path)) : null,
      child: profileImage == null
          ? Text(
              name == null ? name.toString().substring(0, 2) : "MB",
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: widget.radius / 2,
              ),
            )
          : null,
    );
  }
}
