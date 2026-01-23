import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:diary_app/services.dart';
import 'package:flutter/material.dart';

class DiaryForm extends StatefulWidget {
  final VoidCallback toogleForm;
  const DiaryForm({super.key, required this.toogleForm});

  @override
  State<DiaryForm> createState() => _DiaryFormState();
}

class _DiaryFormState extends State<DiaryForm> {
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _textController = TextEditingController();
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

  void _setCurrentHumor(humor) {
    currentHumor = humor;
  }

  var currentHumor = "";
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
        color: const Color.fromARGB(255, 35, 35, 35),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Add an Entry",
                style: TextStyle(color: Colors.green, fontSize: 30),
              ),
              TextField(
                controller: _titleController,
                style: TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: "Title",
                  border: OutlineInputBorder(),
                ),
              ),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: moodMap.entries.map((entry) {
                    return ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color.fromARGB(255, 35, 35, 35),
                      ),
                      onPressed: () => _setCurrentHumor(entry.value),
                      child: Text(entry.value, style: TextStyle(fontSize: 40)),
                    );
                  }).toList(),
                ),
              ),
              TextField(
                maxLines: 10,
                controller: _textController,
                style: TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: "Text",
                  hintStyle: TextStyle(color: Colors.white),
                  border: OutlineInputBorder(),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 0, 255, 8),
                    ),
                    onPressed: widget.toogleForm,
                    child: Text("Cancel"),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(255, 2, 254, 10),
                    ),
                    onPressed: () async {
                      var note = {
                        "date": DateTime.now(),
                        "icon": currentHumor,
                        "title": _titleController.text,
                        "text": _textController.text,
                        "usermail": getUserEmail()?.email,
                      };
                      try {
                        FirebaseFirestore.instance
                            .collection("notes")
                            .add(note);
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text("Note added")));
                      } catch (err) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("not added"),
                            closeIconColor: Colors.red,
                          ),
                        );
                      }
                      setState(() {
                        widget.toogleForm();
                        _textController.clear();
                        _titleController.clear();
                      });
                    },
                    child: Text("Add"),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
