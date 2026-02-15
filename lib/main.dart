import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hive_flutter/hive_flutter.dart';

import 'firebase_options.dart';
import 'screens/category_screen.dart';

/// BACKGROUND HANDLER
Future<void> _firebaseBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  FirebaseMessaging.onBackgroundMessage(_firebaseBackgroundHandler);

  FirebaseFirestore.instance.settings = const Settings(
    persistenceEnabled: true,
  );

  await Hive.initFlutter();
  await Hive.openBox('downloaded_stories');

  runApp(const KidsStoryApp());
}

class KidsStoryApp extends StatefulWidget {
  const KidsStoryApp({super.key});

  @override
  State<KidsStoryApp> createState() => _KidsStoryAppState();
}

class _KidsStoryAppState extends State<KidsStoryApp> {

  @override
  void initState() {
    super.initState();
    setupFCM();
  }

 Future<void> setupFCM() async {
  FirebaseMessaging messaging = FirebaseMessaging.instance;

  await messaging.requestPermission();

  String? token = await messaging.getToken();
  print("DEVICE TOKEN: $token");

  await FirebaseMessaging.instance.subscribeToTopic("new_stories");

  FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    print("Message received: ${message.notification?.title}");
  });
}

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kids Story App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(centerTitle: true),
      ),
      home: const CategoryScreen(),
    );
  }
}
