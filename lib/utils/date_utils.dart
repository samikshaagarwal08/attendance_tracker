bool isSunday(DateTime date) {
  return date.weekday == DateTime.sunday;
}

String defaultStatus(DateTime date) {
  return isSunday(date) ? "Holiday" : "Present";
}
