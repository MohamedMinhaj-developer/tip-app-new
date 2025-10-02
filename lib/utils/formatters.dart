import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

TextInputFormatter decimalPointFormatter(int places) {
  return FilteringTextInputFormatter.allow(RegExp(r'^\d+\.?\d{0,' + places.toString() + '}'));
}

TextInputFormatter alphabeticalFormatter() {
  return FilteringTextInputFormatter.allow(RegExp("[a-zA-Z]"));
}

String removeAllHtmlTags(String htmlText) {
  RegExp exp = RegExp(r"<[^>]*>", multiLine: true, caseSensitive: true);
  return htmlText.replaceAll(exp, '');
}

NumberFormat thousandDigitFormatter = NumberFormat.decimalPatternDigits(
  locale: 'en_us',
  decimalDigits: 2,
);


String formatDate(DateTime dateTime) {
  return "${dateTime.year}-${dateTime.month.toString().padLeft(2, '0')}-${dateTime.day.toString().padLeft(2, '0')}";
}