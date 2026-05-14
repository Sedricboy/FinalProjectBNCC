import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'pages/login_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: const FirebaseOptions(
      apiKey: "AIzaSyC_lx4LPxHjLFF38rjA-pXDiLGaEAa9Ib0",
      authDomain: "finalprojectbncc-a4cec.firebaseapp.com",
      databaseURL:
          "https://finalprojectbncc-a4cec-default-rtdb.asia-southeast1.firebasedatabase.app",
      projectId: "finalprojectbncc-a4cec",
      storageBucket: "finalprojectbncc-a4cec.firebasestorage.app",
      messagingSenderId: "1067011667966",
      appId: "1:1067011667966:web:86dbc52289e2d62c2f32af",
      measurementId: "G-T0E9HL7H2T",
    ),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Final Project',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const LoginPage(),
    );
  }
}
