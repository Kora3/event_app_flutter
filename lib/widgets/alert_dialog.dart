import 'dart:io';
import 'package:event_app_flutter/constants/constants.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'custom_widgets.dart';

Future<void> alerteDialog(BuildContext context, String titre, VoidCallback onTap, {String message = ''}) {
  return showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      if (Platform.isIOS) {
        return CupertinoAlertDialog(
          title: customText(titre, color: whiteColor, fontWeight: FontWeight.bold, fontSize: 20.0),
          content: message.isEmpty ? null : customText(message, color: whiteColor, textAlign: TextAlign.left, fontSize: 15.0),
          actions: [
            CupertinoButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: customText("Annuler", color: whiteColor, fontSize: 15.0),
            ),
            CupertinoButton(
              onPressed: onTap,
              child: customText("Confirmer", color: primaryColor, fontSize: 15.0),
            )
          ],
        );
      } else {
        return AlertDialog(
          title: customText(titre, color: whiteColor, fontWeight: FontWeight.bold, fontSize: 20.0),
          content: message.isEmpty ? null : customText(message, color: whiteColor, textAlign: TextAlign.left, fontSize: 15.0),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: customText("Annuler", color: whiteColor, fontSize: 15.0),
            ),
            TextButton(
              onPressed: onTap,
              child: customText("Confirmer", color: primaryColor, fontSize: 15.0),
            ),
          ],
        );
      }
    },
  );
}
