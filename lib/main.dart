import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:travilo_project/Splash_Screen.dart';
import 'package:travilo_project/firebase_options.dart';

void main()async{
  await WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashPage(),
    );
  }
}
     