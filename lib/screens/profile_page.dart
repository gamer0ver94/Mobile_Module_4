import 'dart:math';

import 'package:diary_app/screens/signout.dart';
import 'package:diary_app/services.dart';
import 'package:diary_app/utils/utils.dart';
import 'package:diary_app/widgets/diary_form.dart';
import 'package:diary_app/widgets/diary_info.dart';
import 'package:diary_app/widgets/auth.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool _showForm = false;
  bool _showInfo = false;
  List<Map<String, dynamic>> notes = [];
  Map<String, dynamic> currentNote = {};
  final user = FirebaseAuth.instance.currentUser;
  final Map<String, String> moodMap = {
    "happy": "😄",
    "satisfied": "🙂",
    "neutral": "😐",
    "confused": "😕",
    "sad": "😢",
    "angry": "😠",
    "stressed": "😫",
    "tired": "😴",
    "calm": "😌",
    "excited": "🤩",
    "love": "😍",
    "anxious": "😰",
    "focused": "🧐",
    "proud": "🏆",
    "bored": "😒",
  };

  @override
  void initState() {
    super.initState();
    loadNotes();
  }

  Future<void> loadNotes() async {
    try {
      notes = await getNotes();
    } catch (e) {
      signOut();
    }
    setState(() {
      if (_showInfo) {
        _showInfo = false;
      }
    });
  }

  void _toogleForm() async {
    try {
      notes = await getNotes();
    } catch (e) {
      signOut();
    }
    setState(() {
      _showForm = !_showForm;
    });
  }

  void _toogleInfo(Map<String, dynamic> note) {
    setState(() {
      currentNote = note;
      _showInfo = !_showInfo;
    });
  }

  String emailParseToName(String email) {
    String tmp = "";
    for (int i = 0; i < email.length; i++) {
      if (["@", ".", "-", "_"].contains(email[i])) {
        break;
      }
      tmp += email[i];
    }
    return tmp;
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Card(
                color: const Color.fromARGB(177, 58, 58, 58),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    ClipOval(
                      child: Image.network(
                        user?.photoURL ??
                            "https://cdn-icons-png.flaticon.com/512/149/149071.png",
                        width: 80,
                        height: 80,
                      ),
                    ),
                    Column(
                      children: [
                        Text(
                          user?.displayName != null
                              ? user!.displayName.toString()
                              : emailParseToName(user!.email.toString()),
                          style: TextStyle(
                            color: const Color.fromARGB(255, 13, 255, 0),
                            fontSize: 25,
                          ),
                        ),
                        Text(
                          "Number of entries: ${notes.length}",
                          style: TextStyle(color: Colors.white),
                        ),
                      ],
                    ),
                    Logout(),
                  ],
                ),
              ),
              if (notes.isEmpty) Text("No Notes"),
              Flexible(
                child: Card(
                  color: const Color.fromARGB(133, 17, 17, 17),
                  child: SingleChildScrollView(
                    child: Column(
                      children: List.generate(
                        min(notes.length, 2),
                        (index) => GestureDetector(
                          onTap: () => _toogleInfo(notes[index]),
                          child: Card(
                            color: const Color.fromARGB(134, 42, 254, 0),
                            child: IntrinsicHeight(
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceAround,
                                children: [
                                  Row(
                                    children: [
                                      Row(
                                        children: [
                                          Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceAround,
                                            children: [
                                              Text(
                                                notes.isNotEmpty
                                                    ? notes[index]["date"]
                                                          .toDate()
                                                          .day
                                                          .toString()
                                                    : "",
                                              ),
                                              Text(
                                                DateFormat("MMMM")
                                                    .format(
                                                      notes[index]["date"]
                                                          .toDate(),
                                                    )
                                                    .toString(),
                                              ),
                                              Text(
                                                notes[index]["date"]
                                                    .toDate()
                                                    .year
                                                    .toString(),
                                              ),
                                            ],
                                          ),
                                          Text(
                                            notes[index].isEmpty
                                                ? ""
                                                : notes[index]["icon"],
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  VerticalDivider(
                                    color: Colors.black,
                                    thickness: 2,
                                    width: 20,
                                  ),
                                  Text(
                                    notes[index]["title"].length < 22
                                        ? notes[index]["title"]
                                        : "${notes[index]["title"].toString().substring(0, 22)} ...",
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Container(
                  height: 200,
                  width: double.infinity,
                  color: const Color.fromARGB(0, 55, 255, 0),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Text(
                          "Your Feeling the last 7 last entries",
                          style: TextStyle(
                            color: const Color.fromARGB(255, 41, 250, 4),
                          ),
                        ),
                        Column(
                          children: moodMap.entries
                              .map(
                                (entry) => Card(
                                  color: const Color.fromARGB(255, 255, 247, 0),
                                  margin: const EdgeInsets.symmetric(
                                    vertical: 4,
                                    horizontal: 8,
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 12,
                                      horizontal: 16,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          entry.value,
                                          style: const TextStyle(fontSize: 18),
                                        ),
                                        Text(
                                          "${getEmotePercentage(notes, entry.key, moodMap).toString()} %",

                                          style: const TextStyle(fontSize: 18),
                                        ),
                                        Text(
                                          entry.key,
                                          style: const TextStyle(fontSize: 18),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 25, 254, 0),
                ),
                onPressed: _toogleForm,
                child: Text(
                  "Create New Entry",
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),

        if (_showForm)
          GestureDetector(
            onTap: _toogleForm,
            child: Container(
              color: Colors.black.withOpacity(0.5),
              width: double.infinity,
              height: double.infinity,
            ),
          ),
        if (_showInfo)
          GestureDetector(
            onTap: () => _toogleInfo({}),
            child: Container(
              color: Colors.black.withOpacity(0.5),
              width: double.infinity,
              height: double.infinity,
            ),
          ),
        if (_showForm) Center(child: DiaryForm(toogleForm: _toogleForm)),
        if (_showInfo)
          Center(
            child: DiaryInfo(note: currentNote, onDeleted: loadNotes),
          ),
      ],
    );
  }
}
