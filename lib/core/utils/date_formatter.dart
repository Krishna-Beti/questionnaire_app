/// Formats ISO 8601 datetime strings into a human-readable format.
class DateFormatter {
  DateFormatter._();

  /// Returns "DD/MM/YYYY HH:MM" from an ISO 8601 string.
  static String format(String isoDateTime) {
    try {
      final dt = DateTime.parse(isoDateTime).toLocal();
      final d = dt.day.toString().padLeft(2, '0');
      final mo = dt.month.toString().padLeft(2, '0');
      final h = dt.hour.toString().padLeft(2, '0');
      final mi = dt.minute.toString().padLeft(2, '0');
      return '$d/$mo/${dt.year}  $h:$mi';
    } catch (_) {
      return isoDateTime;
    }
  }
}
