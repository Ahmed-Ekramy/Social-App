
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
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
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for macos - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.windows:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for windows - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDaO9m2Vvv-WyvI5z_OUkV5y-yc1XbwBDM',
    appId: '1:579042370575:web:f876d551b913a0f266af7a',
    messagingSenderId: '579042370575',
    projectId: 'socialapp-8ab7a',
    authDomain: 'socialapp-8ab7a.firebaseapp.com',
    storageBucket: 'socialapp-8ab7a.firebasestorage.app',
    measurementId: 'G-M2Y1C9EF8H',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyD9hstEPlJ_ycgcUU4TUF9Gh9VwBRZLmDU',
    appId: '1:579042370575:android:8d4ab385667af28a66af7a',
    messagingSenderId: '579042370575',
    projectId: 'socialapp-8ab7a',
    storageBucket: 'socialapp-8ab7a.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyBrxvAHCdAO_ewKAug9aSt53dRFFUog0Fc',
    appId: '1:579042370575:ios:720f922ae4d12f5266af7a',
    messagingSenderId: '579042370575',
    projectId: 'socialapp-8ab7a',
    storageBucket: 'socialapp-8ab7a.firebasestorage.app',
    iosBundleId: 'com.example.socialApp',
  );
}
