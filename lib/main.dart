import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:seguridad/resources/util.dart';
import 'package:seguridad/resources/theme.dart';
import 'package:device_preview/device_preview.dart';


import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'dart:developer' as dev;
import 'package:seguridad/screens/login.dart';
import 'package:seguridad/screens/register.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  String? token = await FirebaseMessaging.instance.getToken();
  dev.log("FCM TOKEN: $token", name: "FIREBASE_INFO");

  gi
  runApp(
    DevicePreview(
      enabled: !kReleaseMode,
      builder: (context) => const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final brightness = View.of(context).platformDispatcher.platformBrightness;

    TextTheme textTheme = createTextTheme(context, "Actor", "Bellota");

    MaterialTheme theme = MaterialTheme(textTheme);
    return MaterialApp(
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      title: 'Flutter Demo',
      theme: brightness == Brightness.light ? theme.light() : theme.dark(),
      initialRoute: 'login',
      routes: {
        'login': (context) => const Login(),
        'register': (context) => const Register(),
      },
    );
  }
}
