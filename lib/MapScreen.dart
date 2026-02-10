import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class GoogleMapExample extends StatefulWidget {
  const GoogleMapExample({super.key});

  @override
  State<GoogleMapExample> createState() => _GoogleMapExampleState();
}

class _GoogleMapExampleState extends State<GoogleMapExample> {
  late GoogleMapController mapController;

  final LatLng _center =LatLng(8.8932, 76.6141);


  void _onMapCreated(GoogleMapController controller){
    mapController=controller;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: GoogleMap(
       onMapCreated:_onMapCreated,
        markers:new Set<Marker>(),
        initialCameraPosition: CameraPosition(target: _center,
        zoom:11.0,
        ),
        
      ),
    );
  }
}