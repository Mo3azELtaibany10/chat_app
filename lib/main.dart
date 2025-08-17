
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'package:untitled/pages/login_screen/login_screen.dart';
import 'package:untitled/pages/register_screen/register_screen.dart';

import 'firebase_options.dart';



void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context)
  {
    return MaterialApp(
      routes: {
        'LoginScreen' : (context)=>LoginScreen(),
        'RegisterScreen' : (context)=>RegisterScreen(),
      },
      initialRoute: 'LoginScreen',
      debugShowCheckedModeBanner: false,
    );
  }
}
