import 'package:firebase_core/firebase_core.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform => web;

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyD6ovb5mx1PYjGadXF-swM3yveiQhpaco',
    authDomain: 'zonex-pro-athletic.firebaseapp.com',
    projectId: 'zonex-pro-athletic',
    storageBucket: 'zonex-pro-athletic.firebasestorage.app',
    messagingSenderId: '1014181010117',
    appId: '1:1014181010117:web:53d92bda8bc21fd6aaaec',
    measurementId: 'G-Y98LG51BP8',
  );
}
