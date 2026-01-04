import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';

class GoogleFormService {
  static const String formUrl =
      "https://docs.google.com/forms/d/e/1FAIpQLSe3Mcs8dqj0zfmYploTKw5Wurk9-us3uL4gKlKlQv4fxXJwNg/viewform?usp=header";

  static Future<void> submitAttendance({
    required DateTime date,
    required String status,
    String inTime = "",
    String outTime = "",
    String reason = "",
  }) async {
    final day = DateFormat('EEEE').format(date);

    final data = {
      "entry.111111": DateFormat('yyyy-MM-dd').format(date),
      "entry.222222": day,
      "entry.333333": inTime,
      "entry.444444": outTime,
      "entry.555555": status,
      "entry.666666": reason,
    };

    await http.post(
      Uri.parse(formUrl),
      body: data,
    );
  }
}
