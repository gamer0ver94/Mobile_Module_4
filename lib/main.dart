import 'package:diary_app/screens/entry_page.dart';
import 'package:diary_app/widgets/home.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: FirebaseOptions(
      apiKey: "AIzaSyAHfZM4lSPP51K2etqb14OAoAhrlmcJ9OU",
      appId: "1:1007936368196:android:539b939d6f7c754e1d5611",
      messagingSenderId:
          "1007936368196-8l5d7ad67ehktn6tsu41onavf0sks78u.apps.googleusercontent.com",
      projectId: "diaryapp-1d580",
    ),
  );
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        textTheme: TextTheme(
          bodyLarge: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
          bodyMedium: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
          bodySmall: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        fontFamily:"game"
      ),
      title: "Diary",
      home: FirebaseAuth.instance.currentUser == null ? EntryPage() : Home(),
    );
  }
}
