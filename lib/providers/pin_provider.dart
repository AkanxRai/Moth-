import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Initialize the provider with an empty string
final pinProvider = StateProvider<String>((ref) => '');

// Update fetchPin to accept a WidgetRef to update the provider state.
Future<void> fetchPin(WidgetRef ref) async {
  try {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) {
      throw Exception("User not authenticated");
    }
    final snapshot =
        await FirebaseFirestore.instance.collection('users').doc(uid).get();
    // Directly fetch the 'pin' field
    final fetchedPin = snapshot.get('pin');
    // Update the provider with the fetched pin
    ref.read(pinProvider.notifier).state = fetchedPin;
  } catch (e) {
    print("Error fetching pin: $e");
  }
}
