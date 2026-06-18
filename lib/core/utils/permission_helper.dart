// import 'package:permission_handler/permission_handler.dart';

/*Untuk permission Android/iOS.

Install:

dependencies:
  permission_handler:

Contoh:

final granted =
    await PermissionHelper
        .requestCamera();

*/

// abstract final class PermissionHelper {
//   PermissionHelper._();

//   /// Camera
//   static Future<bool> requestCamera() async {
//     final status = await Permission.camera.request();

//     return status.isGranted;
//   }

//   /// Storage
//   static Future<bool> requestStorage() async {
//     final status = await Permission.storage.request();

//     return status.isGranted;
//   }

//   /// Gallery
//   static Future<bool> requestPhotos() async {
//     final status = await Permission.photos.request();

//     return status.isGranted;
//   }

//   /// Location
//   static Future<bool> requestLocation() async {
//     final status = await Permission.location.request();

//     return status.isGranted;
//   }

//   /// Notification
//   static Future<bool> requestNotification() async {
//     final status = await Permission.notification.request();

//     return status.isGranted;
//   }

//   /// Open settings
//   static Future<void> openSetting() async {
//     await openAppSettings();
//   }
// }
