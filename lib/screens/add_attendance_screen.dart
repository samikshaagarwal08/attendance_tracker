import 'package:attendance_tracker/services/google_form_service.dart';
import 'package:flutter/material.dart';

void save(DateTime selectedDate, String status, String inTime, String outTime, String reason, BuildContext context) async {
  await GoogleFormService.submitAttendance(
    date: selectedDate,
    status: status,
    inTime: inTime,
    outTime: outTime,
    reason: reason,
  );

  Navigator.pop(context);
}
