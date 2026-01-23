import 'package:diary_app/screens/entry_page.dart';
import 'package:diary_app/widgets/home.dart';
import 'package:diary_app/widgets/auth.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: DecoratedBox(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/gaming_wp.jpg"),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.coffee,
              size: 40,
              color: const Color.fromARGB(255, 0, 254, 8),
            ),
            Text(
              "Welcome",
              style: TextStyle(
                color: const Color.fromARGB(255, 0, 253, 8),
                fontSize: 40,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 152, 254, 0),
                  ),
                  onPressed: () async {
                    final userCredential = await signInWithGoogle();
                    if (userCredential != null) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Home()),
                      );
                    } else {
                      print("not login");
                    }
                  },
                  child: Row(
                    children: [
                      Icon(FontAwesomeIcons.google),
                      Text(" Google", style: TextStyle(color: Colors.black)),
                    ],
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 42, 254, 0),
                  ),
                  onPressed: () async {
                    try {
                      await signInWithGitHub();
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Home()),
                      );
                    } catch (r) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => EntryPage()),
                      );
                    }
                  },
                  child: Row(
                    children: [
                      Icon(FontAwesomeIcons.github),
                      Text(" Github", style: TextStyle(color: Colors.black)),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
