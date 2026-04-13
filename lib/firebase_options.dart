import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }

    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      case TargetPlatform.linux:
        return linux;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyA1kufChM9N08Y9tC6Amkr51ufjuirpcB4',
    authDomain: 'thesanctuaryexamprep.firebaseapp.com',
    projectId: 'thesanctuaryexamprep',
    storageBucket: 'thesanctuaryexamprep.firebasestorage.app',
    messagingSenderId: '405107749960',
    appId: '1:405107749960:web:ab489af18304bdd750547d',
    measurementId: 'G-HHTBTL80CS',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyA1kufChM9N08Y9tC6Amkr51ufjuirpcB4',
    appId: '1:405107749960:web:ab489af18304bdd750547d',
    messagingSenderId: '405107749960',
    projectId: 'thesanctuaryexamprep',
    storageBucket: 'thesanctuaryexamprep.firebasestorage.app',
  );

  static const FirebaseOptions ios = web;
  static const FirebaseOptions macos = web;
  static const FirebaseOptions windows = web;
  static const FirebaseOptions linux = web;
}