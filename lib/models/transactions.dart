import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

enum TransactionType { credit, debit }

class Transaction {
  final String id;
  final String reason;
  final double amount;
  final DateTime dateTime;
  final String uid; // User ID to associate the transaction with a specific user
  final TransactionType type; // Indicates if the transaction is a credit or debit

  Transaction({
    required this.id,
    required this.reason,
    required this.amount,
    required this.dateTime,
    required this.uid,
    required this.type,
  });

  factory Transaction.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return Transaction(
      id: doc.id,
      reason: data['reason'] ?? '',
      amount: data['amount']?.toDouble() ?? 0.0,
      dateTime: (data['dateTime'] as Timestamp).toDate(),
      uid: data['uid'] ?? '',
      type: data['type'] == 'credit'
          ? TransactionType.credit
          : TransactionType.debit,
    );
  }

  // Computed property to get formatted dateTime
  String get formattedDateTime {
    final DateFormat formatter = DateFormat('MMMM d \'at\' h:mma');
    return formatter.format(dateTime);
  }

  // Convert Transaction object to Firestore document
  Map<String, dynamic> toFirestore() {
    return {
      'reason': reason,
      'amount': amount,
      'dateTime': dateTime,
      'uid': uid,
      'type': type == TransactionType.credit ? 'credit' : 'debit',
    };
  }
}

class TransactionService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Add a new transaction
  Future<void> addTransaction(Transaction transaction) async {
    try {
      await _firestore.collection('transactions').add(transaction.toFirestore());
    } catch (e) {
      print('Error adding transaction: $e');
    }
  }

  // Fetch transactions for a specific user
  Stream<List<Transaction>> getUserTransactions(String uid) {
    return _firestore
        .collection('transactions')
        .where('uid', isEqualTo: uid)
        .orderBy('dateTime', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Transaction.fromFirestore(doc))
            .toList());
  }
}
