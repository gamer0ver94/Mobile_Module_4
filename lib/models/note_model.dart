import 'package:cloud_firestore/cloud_firestore.dart';

class NoteModel {
  Timestamp date;
  String icon;
  String text;
  String usermail;

  NoteModel({
    required this.date,
    required this.icon,
    required this.text,
    required this.usermail,
  });

  factory NoteModel.fromFirestore(Map<String, dynamic> data) {
    return NoteModel(
      date: data["date"],
      icon: data["icon"],
      text: data["text"],
      usermail: data["usermail"],
    );
  }
}
