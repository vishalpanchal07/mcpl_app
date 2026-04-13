import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

void selectTime(BuildContext context, TextEditingController controller) async {
  TimeOfDay? pickedTime = await showTimePicker(
    context: context,
    initialTime: TimeOfDay.now(),
  );

  if (pickedTime != null) {
    int hour = pickedTime.hourOfPeriod; // Convert to 12-hour format
    int minute = pickedTime.minute;

    String formattedTime = '$hour:${minute.toString().padLeft(2, '0')}'; // Ensures two-digit minutes

    controller.text = formattedTime; // Example: "1:00"
  }
}

String formatDateTime(DateTime dateTime) {
  return DateFormat('yyyy-MM-dd HH:mm').format(dateTime);
}

TimeOfDay? parseTimeOfDay(String timeString) {
  try {
    DateTime dateTime = DateFormat('H:mm').parse(timeString);
    return TimeOfDay(hour: dateTime.hour, minute: dateTime.minute);
  } catch (e) {
    print("Error parsing time: $e");
    return null;
  }
}
