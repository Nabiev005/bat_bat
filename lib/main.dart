import 'package:bat_bat/app/models/auth/sign_app/view/sign_app_page.dart';
import 'package:bat_bat/app/models/auth/sign_in/view/sign_in_page.dart';
import 'package:bat_bat/app/models/auth/sign_in/view/welcome_page.dart';
import 'package:bat_bat/app/models/home/view/home_page.dart';
import 'package:bat_bat/app/models/nav_bar/view/nav_bar.dart';
import 'package:bat_bat/screens/Splash_Sceen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // make navigation bar transparent
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(systemNavigationBarColor: Colors.transparent),
  );

  // make flutter draw behind navigation bar
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

  runApp(BatBatApp());
}

class BatBatApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BatBat',
      debugShowCheckedModeBanner: false,
      home: MinimalExample(),
    );
  }
}
