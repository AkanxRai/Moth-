import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ui_clone/providers/firebase_provider.dart';

final userProvider = StateNotifierProvider<UserNotifier, UserState>((ref) {
  final firestore = ref.watch(firestoreProvider);
  return UserNotifier(firestore);
});

class UserState {
  final String? uid;
  final String? email;
  final String? firstName;
  final String? lastName;
  final String? address;
  final String? phone;

  UserState(
      {this.uid,
      this.email,
      this.firstName,
      this.lastName,
      this.address,
      this.phone});
}

class UserNotifier extends StateNotifier<UserState> {
  final FirebaseFirestore firestore;

  UserNotifier(this.firestore) : super(UserState());

  Future<void> uploadUser(String? uid, String? email, String? firstName,
      String? lastName, String phone,
      {String? address}) async {
    try {
      await firestore.collection('users').doc(uid).set({
        'email': email,
        'firstName': firstName,
        'lastName': lastName,
        'address': address,
        'phone': phone,
      });
      state = UserState(
          uid: uid,
          email: email,
          firstName: firstName,
          lastName: lastName,
          address: address,
          phone: phone);
      print(
          'User uploaded: $uid, $email, $firstName, $lastName, $address, $phone');
    } catch (e) {
      print('Error creating user: $e');
    }
  }

  Future<void> fetchUser(String uid) async {
    try {
      final doc = await firestore.collection('users').doc(uid).get();
      if (doc.exists) {
        final data = doc.data()!;
        state = UserState(
          uid: uid,
          email: data['email'],
          firstName: data['firstName'],
          lastName: data['lastName'],
          address: data['address'],
          phone: data['phone'],
        );
      }
    } catch (e) {
      print('Error fetching user: $e');
    }
  }

  Future<void> updateUser(String uid, Map<String, dynamic> updatedData) async {
    try {
      final userDoc = firestore.collection('users').doc(uid);
      await userDoc.update(updatedData);

      state = UserState(
        uid: uid,
        email: updatedData['email'] ?? state.email,
        firstName: updatedData['firstName'] ?? state.firstName,
        lastName: updatedData['lastName'] ?? state.lastName,
        address: updatedData['address'] ?? state.address,
        phone: updatedData['phone'] ?? state.phone,
      );
    } catch (e) {
      print('Error updating user: $e');
    }
  }
}
