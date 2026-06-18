Dalam struktur Clean Architecture Flutter, folder:

shared/
└── services/

biasanya digunakan untuk service reusable lintas feature (cross-feature services).

Artinya service tersebut:

dipakai banyak feature
tidak terikat business/domain tertentu
bukan bagian dari satu feature spesifik
reusable secara global

Contoh:

lib/
├── shared/
│   └── services/
│       ├── dialog_service.dart
│       ├── snackbar_service.dart
│       ├── navigation_service.dart
│       ├── file_download_service.dart
│       ├── location_service.dart
│       ├── notification_service.dart
│       ├── biometric_service.dart
│       ├── camera_service.dart
│       └── connectivity_service.dart
│
└── features/
    ├── auth/
    ├── student/
    ├── payment/
    └── profile/
Perbedaan shared/services vs core

Ini sering bikin bingung.

core/

Berisi foundation app.

Contoh:

core/
├── network/
├── router/
├── providers/
├── theme/
├── constants/
├── extensions/
└── utils/

Biasanya low-level dan foundational.

shared/services/

Berisi business-agnostic reusable services.

Contoh:

dialog
snackbar
notification
file upload
location
camera
biometric

Service yang dipakai UI/domain lintas feature.

Kapan masuk shared/services?

Masuk kalau:

1. Dipakai lebih dari satu feature

Contoh:

auth
profile
attendance

semua perlu:

camera

Maka:

✅

shared/services/camera_service.dart
2. Tidak spesifik domain

Contoh:

❌

auth_service.dart

Ini spesifik auth.

Harus di:

features/auth/
3. Service reusable

Contoh:

notification_service
location_service
dialog_service
Contoh service yang cocok
1. dialog_service.dart

Untuk dialog global.

File:

shared/services/dialog_service.dart

Isi:

import 'package:flutter/material.dart';

abstract final class DialogService {
  DialogService._();

  static Future<void>
      showInfo({
    required BuildContext
        context,
    required String title,
    required String message,
  }) async {

    await showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: Text(title),
          content:
              Text(message),
          actions: [
            TextButton(
              onPressed:
                  () {
                Navigator.pop(
                  context,
                );
              },
              child:
                  const Text(
                'OK',
              ),
            ),
          ],
        );
      },
    );
  }

  static Future<bool?>
      showConfirm({
    required BuildContext
        context,
    required String title,
    required String message,
  }) async {

    return showDialog<bool>(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: Text(title),
          content:
              Text(message),
          actions: [
            TextButton(
              onPressed:
                  () {
                Navigator.pop(
                  context,
                  false,
                );
              },
              child:
                  const Text(
                'Batal',
              ),
            ),
            ElevatedButton(
              onPressed:
                  () {
                Navigator.pop(
                  context,
                  true,
                );
              },
              child:
                  const Text(
                'Ya',
              ),
            ),
          ],
        );
      },
    );
  }
}

Pemakaian:

await DialogService
    .showInfo(
  context: context,
  title: 'Success',
  message:
      'Login berhasil',
);
2. snackbar_service.dart

Global snackbar.

shared/services/
snackbar_service.dart

Isi:

import 'package:flutter/material.dart';

abstract final class SnackbarService {
  SnackbarService._();

  static void show({
    required BuildContext
        context,
    required String message,
  }) {

    ScaffoldMessenger.of(
      context,
    )
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content:
              Text(message),
        ),
      );
  }
}
3. location_service.dart

GPS reusable.

Install:

dependencies:
  geolocator:

Isi:

import 'package:geolocator/geolocator.dart';

abstract final class LocationService {
  LocationService._();

  static Future<Position?>
      getCurrentLocation()
      async {

    final enabled =
        await Geolocator
            .isLocationServiceEnabled();

    if (!enabled) {
      return null;
    }

    final permission =
        await Geolocator
            .requestPermission();

    if (permission ==
            LocationPermission
                .denied ||
        permission ==
            LocationPermission
                .deniedForever) {
      return null;
    }

    return Geolocator
        .getCurrentPosition();
  }
}
4. biometric_service.dart

Fingerprint/FaceID.

Install:

dependencies:
  local_auth:

Isi:

import 'package:local_auth/local_auth.dart';

abstract final class BiometricService {
  BiometricService._();

  static final _auth =
      LocalAuthentication();

  static Future<bool>
      authenticate() async {

    return _auth.authenticate(
      localizedReason:
          'Verifikasi identitas',
    );
  }
}
5. notification_service.dart

Push/local notification.

Biasanya wrap:

firebase_messaging
flutter_local_notifications

supaya reusable.

6. file_download_service.dart

Download PDF/Excel reusable.

Dipakai:

student
payment
report
Rule penting

Kalau service spesifik feature:

❌ jangan masuk shared

Misalnya:

auth_service.dart
student_service.dart
payment_service.dart

Harus di:

features/auth/
features/student/
Contoh project PPDB

Shared services:

shared/services/
├── dialog_service.dart
├── snackbar_service.dart
├── image_picker_service.dart
├── pdf_download_service.dart
├── notification_service.dart
├── location_service.dart
├── camera_service.dart
└── biometric_service.dart

Feature service:

features/auth/
└── data/service/
    └── auth_service.dart

features/student/
└── data/service/
    └── student_service.dart
Rule sederhana

Reusable lintas feature → shared/services
Business-specific → features/.../service