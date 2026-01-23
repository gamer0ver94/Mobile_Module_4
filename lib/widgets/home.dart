import 'package:diary_app/screens/calendar_page.dart';
import 'package:diary_app/screens/profile_page.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  int _selectedIndex = 0;

  void _onIndexChange(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  final List<Widget> screens = const [ProfilePage(),CalendarPage()];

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
        child: SafeArea(child: screens.elementAt(_selectedIndex)) ,
      ),
      bottomNavigationBar: BottomNavigationBar(
        iconSize: 30,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.white,
        backgroundColor: const Color.fromARGB(192, 4, 4, 4),
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          BottomNavigationBarItem(icon: Icon(Icons.view_agenda), label: "Calendar"),

        ],
        currentIndex: _selectedIndex,
        onTap: _onIndexChange,
      ),
    );
  }
}
