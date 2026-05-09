import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;

/// Manual Firebase configuration for platforms this project currently supports.
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError(
        'Firebase is not configured for web in this project yet.',
      );
    }

    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
      case TargetPlatform.windows:
        return android;
      case TargetPlatform.iOS:
        throw UnsupportedError(
          'Firebase is not configured for iOS in this project yet.',
        );
      case TargetPlatform.macOS:
        throw UnsupportedError(
          'Firebase is not configured for macOS in this project yet.',
        );
      case TargetPlatform.linux:
        throw UnsupportedError(
          'Firebase is not configured for Linux in this project yet.',
        );
      default:
        throw UnsupportedError(
          'Firebase is not configured for this platform.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyAiHpLRkgpoWoH7nl69wiT_5VZffwkjMPI',
    appId: '1:732913242299:android:9f8c84afd690027a28999e',
    messagingSenderId: '732913242299',
    projectId: 'notification-43c94',
    storageBucket: 'notification-43c94.firebasestorage.app',
  );
}
