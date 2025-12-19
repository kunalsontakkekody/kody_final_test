import 'package:intl/intl.dart';

extension AppDateFormat on DateTime {
  String get format {
    return _dateFormat.format(this);
  }
}

final DateFormat _dateFormat = DateFormat("dd MMM, yyyy");
