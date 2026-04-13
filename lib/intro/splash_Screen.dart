import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:mcpl/authentiction/login_Screen.dart';
import 'package:mcpl/ui/dashboard/dashboard_screen.dart';
import 'package:permission_handler/permission_handler.dart';

class Splash_Screen extends StatefulWidget {
  const Splash_Screen({super.key});

  @override
  State<Splash_Screen> createState() => _Splash_ScreenState();
}

class _Splash_ScreenState extends State<Splash_Screen> {
  @override
  void initState() {
    super.initState();
    RequestLocationPermission();
  }

  Future<void> RequestLocationPermission() async {
    var status = await Permission.location.request();

    if (status.isGranted) {
      print("Location Permission Granted");
      FetchLocation();
    } else if (status.isPermanentlyDenied) {
      print("Location Permission Permanently Denied");
      ShowPermissionDeniedDialog();
    } else {
      print("Permission denied. Please enable it in settings.");
    }
  }

  void ShowPermissionDeniedDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Permission Required"),
        content: Text(
            'Location permission is required to access your current location. Please enable it in your device settings.'),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              openAppSettings();
            },
            child: Text('Open Settings'),
          ),
        ],
      ),
    );
  }

  Future<void> FetchLocation() async {
    try {
      print("Fetching location...");
      Position position = await Geolocator.getCurrentPosition(
        // desiredAccuracy: LocationAccuracy.high,
          locationSettings: LocationSettings(
            accuracy: LocationAccuracy.high,
          ));

      print("Latitude: ${position.latitude}");
      print("Longitude: ${position.longitude}");

      GetStorage().write('lat', position.latitude);
      GetStorage().write('long', position.longitude);

      print("Location fetched. Moving to the next screen...");
      MovingToNext();
    } catch (e) {
      print("Error fetching location: $e");
    }
  }

  Future<void> MovingToNext() async {
    await Future.delayed(Duration(seconds: 4), () {
      print("GetStorage UserId: ${GetStorage().read("UserID")}");
      if (GetStorage().read('UserID') != null) {
        Get.off(() => DashBoardScreen());
        print("User Already Login Then Move to Dashboard");
      } else {
        Get.off(() => Login_Screen());
        print("User Not Login Then Move to Login Screen");
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(1.0)),
      child: Scaffold(
        body: Center(
          child: Image.asset(
            "assets/images/logo.png",
            height: Get.width / 4,
            width: Get.width / 3,
          ),
        ),
      ),
    );
  }
}
