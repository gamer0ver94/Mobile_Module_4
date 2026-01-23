int getEmotePercentage(
    List<Map<String, dynamic>> entries, String moodKey, Map<String, String> moodMap) {
  if (entries.isEmpty) return 0;

  final emoji = moodMap[moodKey];
  if (emoji == null) return 0;

  final lastNotes = entries.length <= 7
      ? entries
      : entries.sublist(entries.length - 7);

  int count = 0;
  for (final note in lastNotes) {
    if (note['icon'] == emoji) count++;
  }

  return ((count / lastNotes.length) * 100).toInt();
}
