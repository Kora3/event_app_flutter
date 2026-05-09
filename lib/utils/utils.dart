import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../constants/constants.dart';

class Utils {

  Future<void> copyThings(String text) async {
    await Clipboard.setData(
        ClipboardData(text: text)).then((value) {
    });
  }

  String compactNumber(int number) {
    return NumberFormat.compact(locale: 'fr').format(number);
  }

  String formatAmount(dynamic balance) {
    NumberFormat myFormat = NumberFormat.decimalPattern('fr');
    return myFormat.format(num.parse(balance.toString()));
  }

  void closeKeyboard(BuildContext context) {
    FocusScope.of(context).requestFocus(FocusNode());
  }

  String truncString(String name, {int count = 20}) {
    return (name.length < count) ? name : name.replaceRange(name.length - (name.length - count), name.length, '...');
  }

  Widget dropDecoration({required Widget child}) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5.0),
        border: Border.all(color: secondaryColor),
      ),
      child: child,
    );
  }
}
