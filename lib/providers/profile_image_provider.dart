import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart'; // Add firebase_storage to your pubspec.yaml
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

final profileImageProvider =
    StateNotifierProvider<ProfileImageNotifier, XFile?>((ref) {
  return ProfileImageNotifier();
});

class ProfileImageNotifier extends StateNotifier<XFile?> {
  ProfileImageNotifier() : super(null);
  final ImagePicker _picker = ImagePicker();

  Future<void> pickImage() async {
    // Pick the image from the gallery
    final XFile? imageFile =
        await _picker.pickImage(source: ImageSource.gallery);
    if (imageFile != null) {
      state = imageFile; // update the state with the selected image
    }
  }

  Future<void> uploadImage() async {
    try {
      final uid = FirebaseAuth.instance.currentUser?.uid;
      if (uid == null) {
        throw Exception("User not authenticated");
      }
      // Ensure an image has been selected
      if (state == null) {
        throw Exception("No image selected");
      }
      // Upload the image file to Firebase Storage
      final storageRef = FirebaseStorage.instance
          .ref()
          .child('profile_images')
          .child('$uid.jpg');
      File file = File(state!.path);
      UploadTask uploadTask = storageRef.putFile(file);
      TaskSnapshot snapshot = await uploadTask;
      // Get the download URL of the uploaded image
      final imageUrl = await snapshot.ref.getDownloadURL();

      // Update Firestore with the download URL
      await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .set({'image': imageUrl}, SetOptions(merge: true));

      print("Image uploaded successfully.");
    } catch (e) {
      print("Error uploading image: $e");
    }
  }

  /// Fetches the profile image URL from Firestore for the current user.
  Future<String?> fetchImage() async {
    try {
      final uid = FirebaseAuth.instance.currentUser?.uid;
      if (uid == null) {
        throw Exception("User not authenticated");
      }
      final docSnapshot =
          await FirebaseFirestore.instance.collection('users').doc(uid).get();
      if (docSnapshot.exists && docSnapshot.data() != null) {
        final imageUrl = docSnapshot.get('image') as String?;
        return imageUrl;
      }
      return null;
    } catch (e) {
      print("Error fetching image: $e");
      return null;
    }
  }
}
