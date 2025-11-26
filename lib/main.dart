import 'package:ad254a/actuator.dart';
import 'package:ad254a/actuator_project.dart';
import 'package:ad254a/bmicalculator.dart';
import 'package:ad254a/dashboard.dart';
import 'package:ad254a/firebase_options.dart';
import 'package:ad254a/home.dart';
import 'package:ad254a/pizza_menu.dart';
import 'package:ad254a/pizzamenu.dart';
import 'package:ad254a/sensor.dart';
import 'package:ad254a/sensor_project.dart';
import 'package:ad254a/sign_in_project.dart';
import 'package:ad254a/sign_up_project.dart';
import 'package:ad254a/signin.dart';
import 'package:ad254a/signin2.dart';
import 'package:ad254a/signup.dart';
import 'package:ad254a/signup2.dart';
import 'package:ad254a/textfield.dart';
import 'package:ad254a/webview.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  try {
    // Elak duplicate initialization masa debug atau reload
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
    }
  } catch (e) {
    print('⚠️ Firebase already initialized: $e');
  }

  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: SignInProject(),
    );
  }
}

