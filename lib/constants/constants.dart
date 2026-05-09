import 'package:flutter/material.dart';

final RegExp emailRegex = RegExp(r"[a-z0-9._-]+@[a-z0-9._-]+\.[a-z]+");

const Color primaryColor = Colors.blue;
const Color secondaryColor = Colors.grey;
final Color secondColor = Colors.grey[900]!;
const Color redColor = Colors.red;
const Color whiteColor = Colors.white;
const Color blackColor = Colors.black;
const Color greenColor = Colors.green;

const Color transparentColor = Colors.transparent;
const Color backgroundColor = Color.fromRGBO(18, 18, 18, 1);

const String fieldError = "Champ invalide";
const String errorTryLater = "Une erreur est survénue, veuillez réessayer plus tard.";
const int textMaxLength = 300;
