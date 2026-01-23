import 'package:diary_app/services.dart';
import 'package:diary_app/widgets/auth.dart';
import 'package:diary_app/widgets/diary_display.dart';
import 'package:diary_app/widgets/diary_info.dart';
import 'package:flutter/material.dart';
import 'package:table_calendar/table_calendar.dart';

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  List<Map<String, dynamic>> notes = [];
  List<Map<String, dynamic>> notesDay = [];
  Map<String, dynamic> note = {};
  bool showInfo = false;
  DateTime firstDate = DateTime.now();
  DateTime lastDate = DateTime.now();
  DateTime focusDay = DateTime.now();
  DateTime? selectedDay = DateTime.now();

  @override
  void initState() {
    super.initState();
    loadNotes();
  }

  void _toogleInfo(note) {
    setState(() {
      showInfo = !showInfo;
      this.note = note;
    });
  }

  Future<void> loadNotesByDate(day) async {
    notesDay = await getNotesbyDay(day);
  }

  Future<void> loadNotes() async {
    try {
      notes = await getNotes();
      notesDay = await getNotesbyDay(focusDay);
      if (notes.isNotEmpty) {
        firstDate = notes[0]["date"].toDate();
        lastDate = notes[notes.length - 1]["date"].toDate();
        if (focusDay.isAfter(lastDate)) {
          focusDay = lastDate;
        } else if (focusDay.isBefore(firstDate)) {
          focusDay = firstDate;
        }
        print("first day$firstDate last day$lastDate");
      }
    } catch (e) {
      signOut();
    }
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Column(
          children: [
            TableCalendar(
              focusedDay: focusDay,
              firstDay: firstDate,
              lastDay: lastDate,
              calendarStyle: CalendarStyle(
                disabledTextStyle: TextStyle(color: Colors.red),
                defaultTextStyle: TextStyle(color: Colors.yellow),
                todayDecoration: BoxDecoration(
                  color: const Color.fromARGB(255, 0, 245, 8),
                  shape: BoxShape.circle,
                ),
                todayTextStyle: TextStyle(
                  color: const Color.fromARGB(255, 0, 0, 0),
                ),
              ),
              selectedDayPredicate: (day) {
                return isSameDay(selectedDay, day);
              },
              onDaySelected: (selectedDay, focusedDay) async {
                final dayNotes = await getNotesbyDay(selectedDay);

                DateTime newFocusDay = focusedDay;
                setState(() {
                  this.selectedDay = selectedDay;
                  focusDay = newFocusDay;
                  notesDay = dayNotes;
                });
              },
            ),
            DiaryDisplay(notes: notesDay, toogleInfo: _toogleInfo),
          ],
        ),
        if (showInfo)
          GestureDetector(
            child: DiaryInfo(note: note, onDeleted: () => {setState(() {
              showInfo=false;loadNotes();note = {};
            })}),
          ),
      ],
    );
  }
}
