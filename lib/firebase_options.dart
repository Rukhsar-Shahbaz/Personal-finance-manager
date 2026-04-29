// File generated manually — replace web appId with your actual value from
// Firebase Console → Project Settings → Your Apps → Web App → Config
//
// For Android: values come from google-services.json (already in android/app/)
// For Web:     values come from Firebase Console → Web App config

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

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
      default:
        // For desktop (Windows/macOS/Linux) — use web config as fallback
        return web;
    }
  }

  // ── Web ──────────────────────────────────────────────────────────────────
  // ⚠️  Replace appId with your actual Web App ID from Firebase Console
  //     Firebase Console → Project Settings → Your Apps → Web App → App ID
  static const FirebaseOptions web = FirebaseOptions(
    apiKey:            'AIzaSyCAsdgQrK5TlZAuxzN02zaKj5P9QvjCcxk',
    authDomain:        'finance-manager-b743c.firebaseapp.com',
    projectId:         'finance-manager-b743c',
    storageBucket:     'finance-manager-b743c.firebasestorage.app',
    messagingSenderId: '128134059419',
    appId:             '1:128134059419:web:928592bd161f168e553d3e',
    // measurementId: 'G-XXXXXXXXXX', // optional — only if Analytics enabled
  );

  // ── Android ──────────────────────────────────────────────────────────────
  // Values from android/app/google-services.json
  static const FirebaseOptions android = FirebaseOptions(
    apiKey:            'AIzaSyCAsdgQrK5TlZAuxzN02zaKj5P9QvjCcxk',
    authDomain:        'finance-manager-b743c.firebaseapp.com',
    projectId:         'finance-manager-b743c',
    storageBucket:     'finance-manager-b743c.firebasestorage.app',
    messagingSenderId: '128134059419',
    appId:             '1:128134059419:android:4ece038fc546d2fd553d3e',
  );

  // ── iOS ───────────────────────────────────────────────────────────────────
  // ⚠️  Add GoogleService-Info.plist to ios/Runner/ and fill these values
  static const FirebaseOptions ios = FirebaseOptions(
    apiKey:            'AIzaSyCAsdgQrK5TlZAuxzN02zaKj5P9QvjCcxk',
    authDomain:        'finance-manager-b743c.firebaseapp.com',
    projectId:         'finance-manager-b743c',
    storageBucket:     'finance-manager-b743c.firebasestorage.app',
    messagingSenderId: '128134059419',
    appId:             'REPLACE_WITH_YOUR_IOS_APP_ID',
    iosClientId:       'REPLACE_WITH_YOUR_IOS_CLIENT_ID',
    iosBundleId:       'com.example.financemanager',
  );
}
