import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DiaryInfo extends StatefulWidget {
  final Map<String, dynamic> note;
  final VoidCallback onDeleted;

  const DiaryInfo({super.key, required this.note, required this.onDeleted});

  @override
  State<DiaryInfo> createState() => _DiaryInfoState();
}

class _DiaryInfoState extends State<DiaryInfo> {
  final weekDay = [
    "Sunday",
    "Monday",
    "Tuesday",
    "Wednesday",
    "Thursday",
    "Friday",
    "Saturday",
  ];

  void _deleteEntry(String id) async {
    try {
      FirebaseFirestore db = FirebaseFirestore.instance;
      await db.collection("notes").doc(id).delete();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            duration: Duration(seconds: 1),
            content: Text("Entry deleted successfully"),
            backgroundColor: Colors.red,
          ),
        );
      }

      widget.onDeleted();
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("Error deleting entry"),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final date = widget.note["date"].toDate();

    return Container(
      height: 300,
      child: Card(
        color: const Color.fromARGB(250, 47, 47, 47),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "${weekDay[date.weekday % 7]}, ${DateFormat("MMMM").format(date)} ${date.day}, ${date.year}",
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 0, 255, 8),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "My feeling:",
                    style: TextStyle(color: Color.fromARGB(255, 1, 255, 9)),
                  ),
                  Text(widget.note["icon"]),
                ],
              ),
              Text(
                widget.note["text"],
                style: TextStyle(color: const Color.fromARGB(255, 0, 249, 8)),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () =>{ _deleteEntry(widget.note["id"]),},
                child: const Text(
                  "Delete Entry",
                  style: TextStyle(color: Colors.red),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
