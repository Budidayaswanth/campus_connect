import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class FirebaseService {
  static bool isInitialized = false;

  static Future<void> initialize() async {
    try {
      if (kIsWeb) {
        // TODO: Add web configuration
        // await Firebase.initializeApp(
        //   options: const FirebaseOptions(
        //     apiKey: "...",
        //     appId: "...",
        //     messagingSenderId: "...",
        //     projectId: "...",
        //   ),
        // );
      } else {
        // For Android/iOS, it expects google-services.json / GoogleService-Info.plist
        // If not present, this might throw. We'll catch it.
        await Firebase.initializeApp();
      }
      isInitialized = true;
      debugPrint("Firebase initialized successfully");
    } catch (e) {
      debugPrint("Firebase initialization failed: $e");
      debugPrint("Proceeding with mock/offline mode if applicable.");
      isInitialized = false;
    }
  }
}
