import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class AbsenPulangPage extends StatefulWidget {
  const AbsenPulangPage({super.key});

  @override
  State<AbsenPulangPage> createState() => _AbsenPulangPageState();
}

class _AbsenPulangPageState extends State<AbsenPulangPage> {
  LatLng lokasiKantor = const LatLng(-6.200000, 106.816666);
  GoogleMapController? mapController;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Absen Pulang"),
        backgroundColor: Colors.blue,
        elevation: 0,
      ),

      body: Column(
        children: [
          // KAMERA
          Container(
            height: 260,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(0),
            ),
            child: const Center(
              child: Text(
                "Camera Face Recognition",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ),

          const SizedBox(height: 10),

          // GOOGLE MAPS
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(18),
                topRight: Radius.circular(18),
              ),
              child: GoogleMap(
                initialCameraPosition: CameraPosition(
                  target: lokasiKantor,
                  zoom: 16,
                ),
                onMapCreated: (controller) {
                  mapController = controller;
                },
                markers: {
                  Marker(
                    markerId: const MarkerId("kantor"),
                    position: lokasiKantor,
                    infoWindow: const InfoWindow(title: "Lokasi Absen"),
                  ),
                },
              ),
            ),
          ),

          // TOMBOL ABSEN
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            child: ElevatedButton(
              onPressed: () {
               
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text(
                "Konfirmasi Absen Pulang",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
