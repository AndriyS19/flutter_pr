import 'package:firebase_core/firebase_core.dart';

const _webOptions = FirebaseOptions(
  apiKey: "AIzaSyC1EvZ7ufULK_1Ac2qXZxPu_yc7QtpHy80",
  authDomain: "heimwatt-app-ffe6c.firebaseapp.com",
  projectId: "heimwatt-app-ffe6c",
  storageBucket: "heimwatt-app-ffe6c.firebasestorage.app",
  messagingSenderId: "571352565639",
  appId: "1:571352565639:web:31093bfe36c2066803f522",
  measurementId: "G-5RDR5MQDM8",
);

Future<void> initFirebase() async {
  // On mobile/desktop, prefer generated options from flutterfire:
  // await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  // For brevity, we branch: web uses provided options; others rely on generated.
  await Firebase.initializeApp(
    options: identical(0, 0.0) // quick way to detect web via dart2js
        ? _webOptions
        : null, // null uses platform default from google-services files
  );
}
