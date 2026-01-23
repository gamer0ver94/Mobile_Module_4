import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

Future<List<Map<String, dynamic>>> getNotes() async {
  final user = getUserEmail();
  String email = "";
  if (user != null){
    email = user.email.toString();
  }

  final notesSnapshot = await FirebaseFirestore.instance
      .collection("notes")
      .where("usermail", isEqualTo: email)
      .orderBy("date")
      .get();

  List<Map<String, dynamic>> n = [];

  for (var note in notesSnapshot.docs) {
    var data = note.data();
    data['id'] = note.id;
    n.add(data);
  }

  return n;
}

Future<List<Map<String, dynamic>>> getNotesbyDay(DateTime date) async {
  final user = getUserEmail();
  String email = user?.email ?? "";

  // Start of day (00:00:00)
  final startOfDay = DateTime(date.year, date.month, date.day);

  // End of day (23:59:59.999)
  final endOfDay = DateTime(date.year, date.month, date.day, 23, 59, 59, 999);

  final notesSnapshot = await FirebaseFirestore.instance
      .collection("notes")
      .where("usermail", isEqualTo: email)
      .where("date", isGreaterThanOrEqualTo: startOfDay)
      .where("date", isLessThanOrEqualTo: endOfDay)
      .orderBy("date")
      .get();

  return notesSnapshot.docs.map((doc) {
    final data = doc.data();
    data['id'] = doc.id;
    return data;
  }).toList();
}



User? getUserEmail(){
  User? user = FirebaseAuth.instance.currentUser;
  return user;
}