
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class DiaryDisplay extends StatefulWidget {
  final List<Map<String, dynamic>> notes;
  final Function(Map<String, dynamic>) toogleInfo;
  const DiaryDisplay({
    super.key,
    required this.notes,
    required this.toogleInfo,
  });
  @override
  State<DiaryDisplay> createState() => _DiaryDisplayState();
}

class _DiaryDisplayState extends State<DiaryDisplay> {
  bool showInfo = false;
  Map<String, dynamic> note = {};
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Card(
          color: const Color.fromARGB(133, 17, 17, 17),
          child: SingleChildScrollView(
            child: Column(
              children: List.generate(
                widget.notes.length,
                (index) => GestureDetector(
                  onTap: () => {
                    widget.toogleInfo(widget.notes[index]),
                  },
                  child: Card(
                    color: const Color.fromARGB(134, 42, 254, 0),
                    child: IntrinsicHeight(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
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
                                        widget.notes.isNotEmpty
                                            ? widget.notes[index]["date"]
                                                  .toDate()
                                                  .day
                                                  .toString()
                                            : "",
                                      ),
                                      Text(
                                        DateFormat("MMMM")
                                            .format(
                                              widget.notes[index]["date"]
                                                  .toDate(),
                                            )
                                            .toString(),
                                      ),
                                      Text(
                                        widget.notes[index]["date"]
                                            .toDate()
                                            .year
                                            .toString(),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    widget.notes[index].isEmpty
                                        ? ""
                                        : widget.notes[index]["icon"],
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
                            widget.notes[index]["title"].length < 22
                                ? widget.notes[index]["title"]
                                : "${widget.notes[index]["title"].toString().substring(0, 22)} ...",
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
      ],
    );
  }
}
