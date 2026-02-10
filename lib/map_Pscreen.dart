import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';

import 'package:latlong2/latlong.dart';


class FlutterMapExample extends StatefulWidget {
  const FlutterMapExample({super.key});

  @override
  State<FlutterMapExample> createState() => _FlutterMapExampleState();
}

class _FlutterMapExampleState extends State<FlutterMapExample> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: FlutterMap(
        options: MapOptions(
          initialCenter: LatLng(34.0522, -118.2437),
          initialZoom: 13.0,
        ),
        children: [
         TileLayer(
              urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
              userAgentPackageName: 'com.example.app',
            ),
          MarkerLayer(
            markers: [
              Marker(
                point: LatLng(34.0522, -118.2437),
                width: 80,
                height: 80,
                child: Icon(Icons.location_pin, color: Colors.red, size: 40),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
