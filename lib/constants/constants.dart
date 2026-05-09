import 'package:flutter/material.dart';

final RegExp emailRegex = RegExp(r"[a-z0-9._-]+@[a-z0-9._-]+\.[a-z]+");

Color primaryColor = Colors.blue;
Color secondaryColor = Colors.grey;
Color secondColor = Colors.grey[900]!;
Color redColor = Colors.red;
Color whiteColor = Colors.white;
Color blackColor = Colors.black;
Color greenColor = Colors.green;

Color transparentColor = Colors.transparent;
Color backgroundColor = const Color.fromRGBO(18, 18, 18, 1);

String fieldError = "Champ invalide";
String errorTryLater = "Une erreur est survénue, veuillez réessayer plutard.";
int textMaxLength = 300;
