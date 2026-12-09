import 'package:flutter/material.dart';
import 'package:graduated_project/pages/Location/location_service.dart';
// import 'package:graduated_project/services/location_service.dart';

class LocationPage extends StatefulWidget {
  const LocationPage({super.key});

  @override
  State<LocationPage> createState() => _LocationPageState();
}

class _LocationPageState extends State<LocationPage> {

  final LocationService locationService = LocationService();

  String location = 'No location yet';

  bool isLoading = false;

  Future<void> getLocation() async {
    setState(() {
      isLoading = true;
    });

    try {
      final position =
          await locationService.getCurrentLocation();

      if (!mounted) return;

      setState(() {
        location =
            'Latitude: ${position.latitude}\n'
            'Longitude: ${position.longitude}';
      });

    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );

    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Location'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text(location),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: isLoading ? null : getLocation,
              child: isLoading
                  ? const CircularProgressIndicator()
                  : const Text('Get My Location'),
            ),

          ],
        ),
      ),
    );
  }
}