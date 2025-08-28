import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class MapPage extends StatefulWidget {
  const MapPage({super.key});

  @override
  MapPageState createState() => MapPageState();
}

class MapPageState extends State<MapPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          FlutterMap(
            options: MapOptions(
              initialCenter: const LatLng(12.8680, 74.9220),
              initialZoom: 18.0,
            ),
            children: [
              TileLayer(
                urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                userAgentPackageName: 'com.example.app',
              ),
              MarkerLayer(
                markers: [
                  Marker(
                      point: LatLng(12.8679, 74.9213),
                      width: 80,
                      height: 80,
                      child: Image.asset("assets/images/car.png")),
                  Marker(
                      point: LatLng(12.8687, 74.9225),
                      width: 80,
                      height: 80,
                      child: Image.asset("assets/images/atm_marker.png")),
                ],
              ),
              PolylineLayer(
                polylines: [
                  Polyline(
                    points: [
                      LatLng(12.8680, 74.9214),
                      LatLng(12.8680, 74.9225),
                    ],
                    strokeWidth: 9.0,
                    color: Colors.grey,
                  ),
                  Polyline(
                    points: [
                      LatLng(12.8680, 74.9225),
                      LatLng(12.8685, 74.9225),
                    ],
                    strokeWidth: 9.0,
                    color: Colors.grey,
                  ),
                ],
              ),
            ],
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: AppBar(
              backgroundColor: Colors.transparent,
              elevation: 0,
              title: Text("Find ATM"),
              leading: IconButton(
                onPressed: () => Navigator.pop(context),
                icon: Icon(Icons.arrow_back_ios_new_rounded),
              ),
            ),
          ),
          Align(
            alignment: Alignment(0, 0.7),
            child: SizedBox(
              height: 60,
              width: 214,
              child: TextButton(
                  style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(Colors.white)),
                  onPressed: () {},
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "500 miles away",
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Color.fromRGBO(108, 108, 112, 1),
                            ),
                      ),
                      Text(
                        "Street Close, Adress, City",
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Colors.black, fontWeight: FontWeight.w600),
                      ),
                    ],
                  )),
            ),
          )
        ],
      ),
    );
  }
}
