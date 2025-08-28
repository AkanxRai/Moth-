import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ui_clone/widgets/credit_segment.dart';
import 'package:ui_clone/widgets/custom_bottom_nav_bar.dart';
import 'package:ui_clone/widgets/debit_segment.dart';
import 'package:ui_clone/widgets/home_section.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {
  @override
  void initState() {
    super.initState();
  }

  final Map<int, Widget> transactions = const <int, Widget>{
    0: Text("Debit"),
    1: Text("Credit"),
  };
  int currentValue = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
            bottomNavigationBar: const CustomBottomNavBar(currentPage: 2),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.fromLTRB(0, 40, 0, 0),
          child: Column(
            children: [
              Container(
                color: Color.fromRGBO(246, 246, 246, 1),
                height: 40,
                child: Center(
                  child: Text(
                    "Transaction History",
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ),
              ),
              HomeSection(
                child: SizedBox(
                  width: double.infinity,
                  child: CupertinoSlidingSegmentedControl(
                    children: transactions,
                    onValueChanged: (int? newValue) {
                      setState(() {
                        currentValue = newValue ?? 0;
                      });
                    },
                    groupValue: currentValue,
                  ),
                ),
              ),
              SizedBox(
                height: MediaQuery.of(context).size.height * 0.8,
                child: currentValue == 0 ? DebitSegment() : CreditSegment(),
              )
            ],
          ),
        ),
      ),
    );
  }
}
