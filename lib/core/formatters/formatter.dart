import 'package:intl/intl.dart';

class TFormatter {
  // customize the date format as needed, here we are using 'dd/MM/yyyy'
  static String formatDate(DateTime? date) {
    date ??= DateTime.now();

    return DateFormat('dd/MM/yyyy').format(date);
  }

  //Customize the currency format as needed, here we are using Indonesian Rupiah
  static String formatCurrency(double amount) {
    return NumberFormat.currency(locale: 'id_ID', symbol: 'Rp').format(amount);
  }

  static String formatNumber(String phoneNumber) {
    // assuming a 10 digit phone number, format it as (123) 456-7890
    if (phoneNumber.length == 10) {
      return '(${phoneNumber.substring(0, 3)}) ${phoneNumber.substring(3, 6)}-${phoneNumber.substring(6)}';
    } else if (phoneNumber.length == 11) {
      return '(${phoneNumber.substring(0, 4)}) ${phoneNumber.substring(4, 7)}-${phoneNumber.substring(7)}';
    } else {
      return phoneNumber;
    }
  }

  static String internationalFormatPhoneNumber(String phoneNumber) {
    // remove any non-digit characters
    var digitsOnly = phoneNumber.replaceAll(RegExp(r'\D'), '');

    // extract the contry code from the digits only
    String countryCode = '+${digitsOnly.substring(0, 2)}';
    digitsOnly = digitsOnly.substring(2);

    // add the remaining digits with proper formatting
    final formattedNumber = StringBuffer();
    formattedNumber.write('(${countryCode}) ');

    int i  = 0;
    while (i < digitsOnly.length) {
      int groupLength = 2;
      if (i == 0 && countryCode == '+62') {
        groupLength = 3; // for Indonesian numbers, the first group is 3 digits
      } 

      int end = i + groupLength;
      formattedNumber.write(digitsOnly.substring(i, end));
      if (end < digitsOnly.length) {
        formattedNumber.write('-');
      }
      i  = end;
    } 
    return '$formattedNumber';
  }
}
