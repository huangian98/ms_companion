import 'package:intl/intl.dart';

/// Shared cached [DateFormat] instances to avoid per-item allocations in lists and exports.
class AppDateFormats {
  AppDateFormats._();

  static final DateFormat yMMMEd = DateFormat.yMMMEd();
  static final DateFormat yMMMd = DateFormat.yMMMd();
  static final DateFormat yMMMdJm = DateFormat.yMMMd().add_jm();
  static final DateFormat mMMd = DateFormat.MMMd();
  static final DateFormat mMMdJm = DateFormat.MMMd().add_jm();
  static final DateFormat md = DateFormat.Md();
  static final DateFormat e = DateFormat.E();
  static final DateFormat eMMMd = DateFormat('E, MMM d');
}
