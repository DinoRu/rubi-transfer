import 'phone_display_formatter.dart';

extension PrettyPhone on String {
  String formatPhone(String? countryCode) {
    return PhoneDisplayFormatter.format(this, countryCode);
  }
}
