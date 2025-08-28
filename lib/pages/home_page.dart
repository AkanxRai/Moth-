import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sizer/sizer.dart';
import 'package:ui_clone/models/profile_image_circle_avatar.dart';
import 'package:ui_clone/providers/flag_provider.dart';
import 'package:ui_clone/widgets/custom_bottom_nav_bar.dart';
import 'package:ui_clone/widgets/geo_tag_atm.dart';
import 'package:ui_clone/widgets/home_section.dart';
import 'package:ui_clone/widgets/quick_actions.dart';
import 'package:ui_clone/widgets/recent_transactions.dart';
import 'package:ui_clone/widgets/wallet_balance.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final completedKYC = ref.watch(completedKYCProvider);
    return Scaffold(
      bottomNavigationBar: const CustomBottomNavBar(currentPage: 0),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              HomeSection(
                child: SizedBox(
                  height: 50,
                  width: double.infinity,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                          onTap: () =>
                              Navigator.pushNamed(context, '/profile_page'),
                          child: ProfileImageCircleAvatar(radius: 20)),
                      Center(
                        child: completedKYC
                            ? Text(
                                "Welcome back, Matt 👋",
                                style: Theme.of(context).textTheme.titleMedium,
                              )
                            : Image(
                                image:
                                    AssetImage('assets/images/moth sec 1.png'),
                                height: 62.px,
                                width: 62.px,
                              ),
                      ),
                      GestureDetector(
                        onTap: () =>
                            Navigator.pushNamed(context, '/notification'),
                        child: Image(
                          image: AssetImage("assets/icons/notification.png"),
                          height: 30,
                          width: 30,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),
              HomeSection(child: WalletBalance()),
              SizedBox(height: 10),
              completedKYC
                  ? Container()
                  : HomeSection(
                      child: GestureDetector(
                        onTap: () => Navigator.of(context)
                            .pushNamed('/create_account_finish'),
                        child: Container(
                          width: double.infinity,
                          height: 52.px,
                          decoration: BoxDecoration(
                            color: Color.fromRGBO(0, 122, 255, 1),
                            borderRadius: BorderRadius.circular(12.px),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(15.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Complete your KYC',
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall
                                      ?.copyWith(
                                          color: Colors.white,
                                          fontSize: 14.65.px,
                                          fontWeight: FontWeight.w700),
                                ),
                                Icon(
                                  Icons.arrow_forward_ios,
                                  size: 10.px,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
              SizedBox(height: 20),
              HomeSection(
                child: Container(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Quick actions",
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ),
              ),
              SizedBox(height: 10),
              Padding(
                padding: EdgeInsets.fromLTRB(16.px, 0, 19.px, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    QuickActions(
                      icon: AssetImage("assets/icons/send-2.png"),
                      label: "Send",
                      color: Color.fromRGBO(193, 232, 235, 1),
                      onTap: () => Navigator.pushNamed(context, '/send_money'),
                    ),
                    QuickActions(
                      icon: AssetImage("assets/icons/send-2.png"),
                      label: "Request",
                      color: Color.fromRGBO(244, 242, 227, 1),
                      rotationAngle: 3.14,
                      onTap: () =>
                          Navigator.pushNamed(context, '/request_money'),
                    ),
                    QuickActions(
                      icon: AssetImage("assets/icons/arrange-square.png"),
                      label: "Swap",
                      color: Color.fromRGBO(241, 224, 255, 1),
                      onTap: () => Navigator.pushNamed(context, '/swap_home'),
                    ),
                    QuickActions(
                      icon: AssetImage("assets/icons/transaction-minus.png"),
                      label: "Withdraw",
                      border: true,
                      color: Color.fromRGBO(255, 255, 255, 1),
                      onTap: () =>
                          Navigator.pushNamed(context, '/withdraw_home'),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              GeoTagAtm(),
              SizedBox(height: 20),
              HomeSection(child: RecentTransactions())
            ],
          ),
        ),
      ),
    );
  }
}
