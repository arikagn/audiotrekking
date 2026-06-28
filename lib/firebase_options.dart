// ISTRUZIONI: Questo file viene generato automaticamente da FlutterFire CLI.
// Esegui il comando:
//   flutterfire configure --project=IL-TUO-PROGETTO-FIREBASE
// per generare questo file con le tue credenziali reali.
//
// Oppure crealo manualmente dal tuo progetto Firebase Console:
// https://console.firebase.google.com

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError('Web non supportato');
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        throw UnsupportedError('Piattaforma non supportata');
    }
  }

  // ⚠️ SOSTITUISCI questi valori con quelli del tuo progetto Firebase
  // Li trovi in: Firebase Console → Impostazioni progetto → Le tue app
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'INSERISCI_API_KEY_ANDROID',
    appId: 'INSERISCI_APP_ID_ANDROID',
    messagingSenderId: 'INSERISCI_SENDER_ID',
    projectId: 'INSERISCI_PROJECT_ID',
    storageBucket: 'INSERISCI_PROJECT_ID.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'INSERISCI_API_KEY_IOS',
    appId: 'INSERISCI_APP_ID_IOS',
    messagingSenderId: 'INSERISCI_SENDER_ID',
    projectId: 'INSERISCI_PROJECT_ID',
    storageBucket: 'INSERISCI_PROJECT_ID.appspot.com',
    iosBundleId: 'it.audiotrekking.app',
  );
}
