import 'package:carousel_slider/carousel_slider.dart';
import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';
import 'package:ui_clone/pages/map.dart';

class GeoTagAtm extends StatefulWidget {
  const GeoTagAtm({super.key});

  @override
  _GeoTagAtmState createState() => _GeoTagAtmState();
}

class _GeoTagAtmState extends State<GeoTagAtm> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 121.px,
          child: CarouselSlider.builder(
            itemCount: 2,
            options: CarouselOptions(
              enableInfiniteScroll: false,
              height: 121.px,
              viewportFraction: 0.9,
              onPageChanged: (index, reason) {
                setState(() {
                  _currentIndex = index;
                });
              },
            ),
            itemBuilder: (BuildContext context, int index, int realIndex) {
              return Container(
                margin: EdgeInsets.symmetric(horizontal: 5.0),
                width: MediaQuery.of(context).size.width * 0.9,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(13.px),
                  child: Container(
                    color: index == 0
                        ? Color.fromRGBO(0, 122, 255, 1)
                        : Color.fromRGBO(0, 41, 148, 1),
                    child: GestureDetector(
                      onTap: index == 0
                          ? () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => MapPage()),
                              )
                          : () {},
                      child: Stack(
                        children: [
                          Positioned(
                            top: -68.px,
                            left: 180.px,
                            child: Container(
                              width: 213.5.px,
                              height: 213.5.px,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: index == 0
                                    ? Color.fromRGBO(0, 41, 148, 1)
                                    : Color.fromRGBO(0, 41, 148, 1),
                                backgroundBlendMode: BlendMode.softLight,
                              ),
                            ),
                          ),
                          Positioned(
                            top: 90,
                            left: 200,
                            child: Container(
                              width: 214.px,
                              height: 214.px,
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: Color.fromRGBO(44, 145, 255, 1),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 33.px, vertical: 28.px),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                    index == 0
                                        ? 'Geo Tag ATM'
                                        : 'Moth Buisness',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyLarge
                                        ?.copyWith(
                                          color: Colors.white,
                                        )),
                                SizedBox(height: 5),
                                Text(
                                    index == 0
                                        ? 'View all Moth ATMs, up \n to 500 miles from you'
                                        : 'Receive payments from \nyour employers via moth',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                          color: Colors.white,
                                        )),
                              ],
                            ),
                          ),
                          Padding(
                            padding:
                                EdgeInsets.fromLTRB(186.77.px, 19.55.px, 0, 0),
                            child: Image(
                              image: AssetImage(index == 0
                                  ? 'assets/images/atm.png'
                                  : 'assets/images/dol.png'),
                              height: 147.52.px,
                              width: 121.53.px,
                            ),
                          ),
                          if (index == 1)
                            Padding(
                              padding: const EdgeInsets.fromLTRB(250, 10, 0, 0),
                              child: Container(
                                height: 25.px,
                                width: 110.px,
                                decoration: BoxDecoration(
                                    color: Colors.black12,
                                    borderRadius: BorderRadius.circular(13)),
                                child: Center(
                                  child: Text(
                                    "Coming soon",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              ),
                            )
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Center(
            child: DotsIndicator(
              dotsCount: 2,
              position: _currentIndex,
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
        ),
      ],
    );
  }
}
