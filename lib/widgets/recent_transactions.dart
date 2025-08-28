import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:ui_clone/pages/history_page.dart';
import 'package:ui_clone/providers/firebase_provider.dart';
import 'package:ui_clone/widgets/home_section.dart';
import 'package:ui_clone/models/recent_list_tile.dart';

class RecentTransactions extends ConsumerWidget {
  const RecentTransactions({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userState = ref.watch(userProvider);

    return userState.when(
      data: (user) {
        if (user == null) {
          return const Center(child: Text("No user logged in"));
        }

        final transactionsRef = FirebaseFirestore.instance
            .collection("transactions")
            .where("uid", isEqualTo: user.uid)
            .orderBy("dateTime", descending: true)
            .limit(10);

        return StreamBuilder<QuerySnapshot>(
          stream: transactionsRef.snapshots(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }

            if (snapshot.hasError) {
              return Center(child: Text("Error: ${snapshot.error}"));
            }

            if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
              return const Center(child: Text("No recent transactions"));
            }

            final transactions = snapshot.data!.docs.map((doc) {
              final data = doc.data() as Map<String, dynamic>;
              return {
                "id": doc.id,
                "reason": data["reason"] ?? "Unknown",
                "dateTime": data["dateTime"] != null
                    ? (data["dateTime"] as Timestamp).toDate().toString()
                    : "Unknown Date",
                "amount": data["amount"]?.toString() ?? "0",
                "type": data["type"] ?? "debit",
              };
            }).toList();

            final List<Color> colors = [
              const Color.fromRGBO(238, 221, 252, 1),
              const Color.fromRGBO(242, 240, 224, 1),
              const Color.fromRGBO(193, 232, 235, 1),
            ];

            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(13.px),
              ),
              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Recent",
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(fontWeight: FontWeight.w600),
                        ),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => const HistoryPage()),
                            );
                          },
                          child: Text("View all",
                              style: Theme.of(context).textTheme.bodyMedium),
                        ),
                      ],
                    ),
                  ),
                  HomeSection(
                    child: ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: transactions.length,
                      itemBuilder: (context, index) {
                        final color = colors[index % colors.length];
                        final transaction = transactions[index];
                        final isCredit = transaction['type'] == 'credit';

                        return RecentListTile(
                          imageAsset: isCredit
                              ? "assets/icons/credit_arrow.png"
                              : "assets/icons/debit_arrow.png",
                          backgroundColor: color,
                          titleText: transaction['reason']!,
                          subtitleText: transaction['dateTime']!,
                          trailingText:
                              "${isCredit ? '+' : '-'} \$${transaction['amount']}",
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (err, stack) =>
          Center(child: Text("Error loading transactions: $err")),
    );
  }
}
