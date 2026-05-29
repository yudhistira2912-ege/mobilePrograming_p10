import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    // 1. UBAH DI BAGIAN INI: Dari throw UnsupportedError menjadi return web
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      default:
        throw UnsupportedError('Platform not configured.');
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCoc-GiFepUrWBi4ivNL7WNaryzGmXwETc',
    appId: '1:708369384297:android:bf83cfa74b22b2c27233f8',
    messagingSenderId: '708369384297',
    projectId: 'pertemuan10-c1b40',
    storageBucket: 'pertemuan10-c1b40.appspot.com',
  );

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: "AIzaSyBzYqHHwT97oDfQ12CRgqTDyt9yIuYz6s4",
    authDomain: "pertemuan10-c1b40.firebaseapp.com",
    projectId: "pertemuan10-c1b40",
    storageBucket: "pertemuan10-c1b40.firebasestorage.app",
    messagingSenderId: "708369384297",
    appId: "1:708369384297:web:db4557313b992bc97233f8",
    measurementId: "G-DWQD414T7J",
  );
}
