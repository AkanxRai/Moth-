import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:ui_clone/providers/firebase_provider.dart';
import 'package:ui_clone/widgets/home_section.dart';
import 'package:ui_clone/models/contact_list_tile.dart';

class CreditSegment extends ConsumerWidget {
  const CreditSegment({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final List<Color> colors = [
      Color.fromRGBO(238, 221, 252, 1),
      Color.fromRGBO(242, 240, 224, 1),
      Color.fromRGBO(193, 232, 235, 1),
    ];
    final transactionsRef =
        FirebaseFirestore.instance.collection("transactions");
    final userState = ref.watch(userProvider);

    final userId = userState.when(
      data: (user) => user?.uid ?? '',
      loading: () => '',
      error: (err, stack) => '',
    );
    final credits = transactionsRef
        .where("uid", isEqualTo: userId)
        .where("type", isEqualTo: "credit")
        .snapshots();

    return StreamBuilder<QuerySnapshot>(
      stream: credits,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }
        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
          return Center(child: Text('No credits found'));
        }
        final credited = snapshot.data!.docs;

        return ListView.builder(
          physics: BouncingScrollPhysics(),
          itemCount: credited.length,
          itemBuilder: (context, index) {
            final credit = credited[index];
            final color = colors[index % colors.length];

            return HomeSection(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 5),
                child: ContactListTile(
                  title: credit['reason'].toString(),
                  subtitle: DateFormat('MMMM d \'at\' h:mma')
                      .format((credit['dateTime'] as Timestamp).toDate())
                      .toString(),
                  trailingText: "+ \$${credit['amount']}",
                  color: color,
                  profile: Image.asset(
                    'assets/icons/credit_arrow.png',
                    width: 13,
                    height: 13,
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
