import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:ui_clone/models/black_text_button.dart';
import 'package:ui_clone/widgets/custom_bottom_nav_bar.dart';
import 'package:ui_clone/widgets/home_section.dart';

class CardsPage extends StatefulWidget {
  const CardsPage({super.key});

  @override
  State<CardsPage> createState() => _CardsPageState();
}

class _CardsPageState extends State<CardsPage> {
  int currentSlide = 0;
  final List<String> images = [
    "assets/images/Card_black.png",
    "assets/images/Card_black.png",
    "assets/images/Card_green.png",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
            bottomNavigationBar:const CustomBottomNavBar(currentPage: 1),

      appBar: AppBar(
        title: Text(
          "Cards",
          style: Theme.of(context)
              .textTheme
              .bodyLarge
              ?.copyWith(fontWeight: FontWeight.w700),
        ),
        centerTitle: true,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CarouselSlider.builder(
              itemCount: images.length,
              itemBuilder: (context, index, realIndex) {
                return AnimatedOpacity(
                  opacity: currentSlide == index ? 1.0 : 0.5,
                  duration: Duration(milliseconds: 800),
                  child: Image.asset(
                    images[index],
                  ),
                );
              },
              options: CarouselOptions(
                enlargeCenterPage: true,
                aspectRatio: 16 / 9,
                autoPlay: true,
                viewportFraction: 0.7,
                enableInfiniteScroll: true,
                autoPlayAnimationDuration: Duration(milliseconds: 10),
                onPageChanged: (index, reason) {
                  setState(() {
                    currentSlide = index;
                  });
                },
              ),
            ),
            Center(
              child: DotsIndicator(
                dotsCount: images.length,
                position: currentSlide,
                decorator: DotsDecorator(
                  activeColor: Colors.blue,
                  color: const Color.fromARGB(255, 206, 219, 226),
                  size: const Size.square(9.0),
                  activeSize: const Size.square(9.0),
                  activeShape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(5.0),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 20,
            ),
            HomeSection(
              child: Container(
                height: 350,
                width: double.infinity,
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(13.px)),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Create your instant\n credit & debit cards",
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontSize: 24.px,
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                      ListTile(
                        leading: Image.asset(
                          'assets/images/card_creation.png',
                          width: 36.px,
                          height: 36.px,
                        ),
                        title: Text(
                          "Card Creation Fee",
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        subtitle: Text("\$2",
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(fontWeight: FontWeight.w600)),
                      ),
                      ListTile(
                        leading: Image.asset(
                          'assets/images/transaction_fees.png',
                          width: 36.px,
                          height: 36.px,
                        ),
                        title: Text(
                          "Transaction Fees",
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        subtitle: Text("None",
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(fontWeight: FontWeight.w600)),
                      ),
                      ListTile(
                        leading: Image.asset(
                          'assets/images/security.png',
                          width: 36.px,
                          height: 36.px,
                        ),
                        title: Text(
                          "Security",
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        subtitle: Text("100% Guaranteed",
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            HomeSection(
                child: BlackTextButton(
                    text: "Create My Virtual Card",
                    onPressed: () {
                      Navigator.pushNamed(context, '/cards_create');
                    }))
          ],
        ),
      ),
    );
  }
}
