import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:ui_clone/models/black_text_button.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  // Track the current carousel index
  int _currentIndex = 0;

  // Define your image list as a state variable
  final List<Map<String, String>> imgList = [
    {
      'img': 'assets/images/mobile.png',
      'title': 'Banking made simple for you.',
      'subtitle':
          'All your banking needs in one place, accessible anywhere and anytime'
    },
    {
      'img': 'assets/images/splash_cards.png',
      'title': 'Card Payments made seamless.',
      'subtitle': 'Create cards for seamless local international transactions'
    },
    {
      'img': 'assets/images/mobile-2.png',
      'title': 'Withdrawal made simple for you.',
      'subtitle': 'Get on demand access to ATM cash withdrawals'
    }
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Dots Indicator updated with the current index.
            Padding(
              padding: const EdgeInsets.only(top: 55, bottom: 39),
              child: Align(
                alignment: Alignment.topCenter,
                child: DotsIndicator(
                  dotsCount: imgList.length,
                  position: _currentIndex,
                  decorator: DotsDecorator(
                    activeColor: Colors.blue,
                    color: Colors.white,
                    size: const Size(49.0, 5.0),
                    activeSize: const Size(49.0, 5.0),
                    activeShape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                  ),
                ),
              ),
            ),
            CarouselSlider.builder(
              itemCount: imgList.length,
              itemBuilder: (BuildContext context, int index, int realIndex) {
                final item = imgList[index];
                return Column(
                  children: [
                    Expanded(
                      child: Stack(
                        children: [
                          Positioned(
                            child: SizedBox(
                              width: MediaQuery.of(context).size.width,
                              // height: MediaQuery.of(context).size.height * 0.8,
                              child: Image.asset(
                                item['img']!,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                          Positioned(
                            child: SizedBox(
                              width: MediaQuery.of(context).size.width,
                              height: MediaQuery.of(context).size.height,
                              child: Image.asset(
                                "assets/images/shadow_effect.png",
                                fit: BoxFit.fill,
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: 200,
                            left: 15,
                            right: 15,
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 40),
                              child: Column(
                                children: [
                                  Text(
                                    item['title']!,
                                    style: Theme.of(context)
                                        .textTheme
                                        .titleMedium
                                        ?.copyWith(
                                            fontSize: 29.5,
                                            color: Colors.white),
                                    textAlign: TextAlign.center,
                                  ),
                                  Text(
                                    item['subtitle']!,
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                            color: const Color.fromRGBO(
                                                72, 72, 74, 1)),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                );
              },
              options: CarouselOptions(
                height: MediaQuery.of(context).size.height,
                aspectRatio: 9 / 16,
                viewportFraction: 1.0,
                scrollPhysics: const ScrollPhysics(),
                autoPlay: true,
                autoPlayAnimationDuration: const Duration(milliseconds: 800),
                onPageChanged: (index, reason) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.4,

              // width: 168,
              // child: FloatingActionButton.extended(
              //   onPressed: () {
              //     Navigator.pushNamed(context, '/create_account');
              //   },
              //   label: const Text("Get started",
              //       style: TextStyle(
              //           fontSize: 17,
              //           fontWeight: FontWeight.w600,
              //           color: Colors.white)),
              //   backgroundColor: const Color.fromRGBO(0, 122, 255, 1),
              // ),
              child: BlackTextButton(
                height: 48,
                text: "Get Started",
                onPressed: () {
                  Navigator.pushNamed(context, '/create_account');
                },
                color: Color.fromRGBO(0, 122, 255, 1),
              ),
            ),
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.4,
              // child: FloatingActionButton.extended(
              //   onPressed: () {
              //     Navigator.pushNamed(context, '/sign_in');
              //   },
              //   label: const Text("Sign in",
              //       style: TextStyle(
              //           fontSize: 17,
              //           fontWeight: FontWeight.w600,
              //           color: Colors.black)),
              //   backgroundColor: Colors.white,
              // ),
              child: BlackTextButton(
                height: 48,
                text: "Sign in",
                onPressed: () {
                  Navigator.pushNamed(context, '/sign_in');
                },
                color: Colors.white,
              ),
            ),
          ],
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }
}
