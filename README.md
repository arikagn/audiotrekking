# 📱 AudioTrekking App — Flutter

App ufficiale di [audiotrekking.it](https://www.audiotrekking.it) per Android e iOS.
Tecnologia: **Flutter** (WebView + Firebase Push Notifications)

---

## 🚀 Come configurare e avviare il progetto

### 1. Prerequisiti
- [Flutter SDK](https://docs.flutter.dev/get-started/install) ≥ 3.0
- Android Studio o VS Code con estensione Flutter
- Un account [Firebase](https://console.firebase.google.com)

---

### 2. Installa le dipendenze
```bash
flutter pub get
```

---

### 3. Configura Firebase (obbligatorio per le notifiche push)

#### a) Crea il progetto Firebase
1. Vai su [console.firebase.google.com](https://console.firebase.google.com)
2. Crea un nuovo progetto: `audiotrekking`
3. Abilita **Cloud Messaging** (FCM) nelle impostazioni

#### b) Aggiungi le app Android e iOS
- **Android:** Package name → `it.audiotrekking.app`
- **iOS:** Bundle ID → `it.audiotrekking.app`

#### c) Scarica i file di configurazione
- Android: `google-services.json` → metti in `android/app/`
- iOS: `GoogleService-Info.plist` → metti in `ios/Runner/`

#### d) Genera `firebase_options.dart` automaticamente
```bash
# Installa FlutterFire CLI
dart pub global activate flutterfire_cli

# Configura (scegli il tuo progetto Firebase)
flutterfire configure --project=audiotrekking
```
Questo sovrascrive `lib/firebase_options.dart` con le tue credenziali reali.

---

### 4. Avvia l'app

```bash
# Android
flutter run -d android

# iOS (macOS obbligatorio)
flutter run -d ios
```

---

## 📲 Come inviare notifiche push

### Dal pannello Firebase (test rapido)
1. Firebase Console → **Cloud Messaging** → **Crea campagna**
2. Scegli titolo e messaggio
3. Target: Topic → `all` (tutti gli utenti) o `audiotrekking`
4. Invia

### Via API (da WordPress/backend)
```bash
curl -X POST https://fcm.googleapis.com/fcm/send \
  -H "Authorization: key=IL_TUO_SERVER_KEY" \
  -H "Content-Type: application/json" \
  -d '{
    "to": "/topics/all",
    "notification": {
      "title": "Nuovo percorso disponibile! 🎧",
      "body": "Scopri il nuovo itinerario sulle Dolomiti"
    },
    "data": {
      "url": "https://www.audiotrekking.it/percorsi/dolomiti"
    }
  }'
```

### Plugin WordPress consigliato
Usa **OneSignal** o **FCM Push Notification** per inviare notifiche direttamente dall'editor WordPress.

---

## 📁 Struttura del progetto

```
lib/
├── main.dart                    # Entry point
├── firebase_options.dart        # Config Firebase (da generare)
├── screens/
│   ├── splash_screen.dart       # Schermata iniziale animata
│   ├── home_screen.dart         # WebView principale
│   └── no_internet_screen.dart  # Schermata offline
├── services/
│   └── notification_service.dart # Gestione FCM
└── widgets/
    └── loading_overlay.dart     # Overlay caricamento
```

---

## 🏗️ Build per produzione

### Android (APK / AAB per Play Store)
```bash
# APK universale
flutter build apk --release

# Bundle per Google Play (consigliato)
flutter build appbundle --release
```
Il file si trova in: `build/app/outputs/`

### iOS (per App Store)
```bash
flutter build ios --release
# Poi apri Xcode e fai Archive + Upload
```

---

## 🎨 Personalizzazione

| Cosa cambiare | Dove |
|---|---|
| URL del sito | `lib/screens/home_screen.dart` → `_homeUrl` |
| Colore principale | `lib/main.dart` → `seedColor` |
| Nome app Android | `android/app/src/main/AndroidManifest.xml` → `android:label` |
| Icona app | Sostituisci i file in `android/app/src/main/res/mipmap-*/` |
| Topic notifiche | `lib/services/notification_service.dart` |

---

## ✅ Funzionalità incluse

- [x] WebView con supporto JavaScript completo
- [x] Barra progresso caricamento pagina
- [x] Navigazione avanti/indietro
- [x] Pulsante home e refresh
- [x] Gestione tasto "indietro" hardware Android
- [x] Schermata offline con retry automatico
- [x] Splash screen animata
- [x] Notifiche push Firebase (foreground + background)
- [x] Iscrizione automatica ai topic FCM
- [x] Supporto Android 5.0+ (API 21+)
- [x] Supporto iOS 12+

---

## 📞 Supporto

Per problemi con Flutter: [docs.flutter.dev](https://docs.flutter.dev)
Per problemi con Firebase: [firebase.google.com/docs](https://firebase.google.com/docs)
