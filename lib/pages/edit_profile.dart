import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:ui_clone/models/black_text_button.dart';
import 'package:ui_clone/models/custom_app_bar.dart';
import 'package:ui_clone/models/custom_text_form_field.dart';
import 'package:ui_clone/models/profile_image_circle_avatar.dart';
import 'package:ui_clone/providers/profile_image_provider.dart';
import 'package:ui_clone/providers/user_provider.dart';
import 'package:ui_clone/widgets/home_section.dart';

class EditProfile extends ConsumerStatefulWidget {
  const EditProfile({super.key});

  @override
  ConsumerState<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends ConsumerState<EditProfile> {
  XFile? _tempImage;
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;

  @override
  void initState() {
    super.initState();
    final userDetails = ref.read(userProvider);
    _nameController = TextEditingController(text: userDetails.firstName);
    _emailController = TextEditingController(text: userDetails.email);
    _phoneController = TextEditingController(text: userDetails.phone);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    // Use the provider’s pickImage method.
    await ref.read(profileImageProvider.notifier).pickImage();
    // Update the local _tempImage from the provider’s state.
    setState(() {
      _tempImage = ref.read(profileImageProvider);
    });
  }

  Future<void> _saveChanges() async {
    // If an image was selected, upload it.
    if (_tempImage != null) {
      await ref.read(profileImageProvider.notifier).uploadImage();
    }

    final updatedData = {
      'firstName': _nameController.text,
      'email': _emailController.text,
      'phone': _phoneController.text,
    };

    final uid = ref.read(userProvider).uid;

    if (uid != null) {
      await ref.read(userProvider.notifier).updateUser(uid, updatedData);
    } else {
      print("User UID is null!");
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(text: "Edit Profile", color: Colors.transparent),
      body: SingleChildScrollView(
        child: HomeSection(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 24),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(13),
                    color: Colors.white,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    child: Column(
                      children: [
                        ProfileImageCircleAvatar(
                          radius: 50,
                          image: _tempImage,
                        ),
                        SizedBox(height: 14),
                        TextButton(
                          style: ButtonStyle(
                            backgroundColor:
                                MaterialStateProperty.all(Colors.black),
                          ),
                          onPressed: _pickImage,
                          child: Text(
                            "Add picture",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Form(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Name",
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(fontWeight: FontWeight.w500),
                    ),
                    SizedBox(height: 8),
                    CustomTextFormField(
                      hintText: "Mattew Boye",
                      controller: _nameController,
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Moth Tag",
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(fontWeight: FontWeight.w500),
                    ),
                    SizedBox(height: 8),
                    CustomTextFormField(
                      prefix: "@",
                      hintText: "@matt",
                      controller: _nameController,
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Email",
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(fontWeight: FontWeight.w500),
                    ),
                    SizedBox(height: 8),
                    CustomTextFormField(
                      hintText: "mattboye@example.com",
                      controller: _emailController,
                    ),
                    SizedBox(height: 20),
                    Text(
                      "Phone",
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(fontWeight: FontWeight.w500),
                    ),
                    SizedBox(height: 8),
                    CustomTextFormField(
                      hintText: "+1234567890",
                      controller: _phoneController,
                    ),
                    SizedBox(height: 20),
                    SizedBox(height: 20),
                    BlackTextButton(
                      text: "Save Changes",
                      onPressed: _saveChanges,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
