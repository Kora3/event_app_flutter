import 'dart:io';
import 'package:event_app_flutter/constants/constants.dart';
import 'package:event_app_flutter/utils/utils.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void showSnackBarMessage(BuildContext context, String title, {bool isTop = false}) {
  ScaffoldMessenger.of(context)..hideCurrentSnackBar()..showSnackBar(
    SnackBar(
      showCloseIcon: true,
      closeIconColor: whiteColor,
      backgroundColor: primaryColor,
      behavior: SnackBarBehavior.floating,
      margin: EdgeInsets.only(bottom: (isTop) ? MediaQuery.of(context).size.height - 150 : 10,
        left: 10, right: 10, top: (isTop) ? 10 : 0),
      content: customText(title, fontSize: 15.0, color: whiteColor,),
    ),
  );
}

Widget myDivider({double thickness = 0.2}) {
  return Divider(color: secondaryColor, height: 0, thickness: thickness,);
}

Widget myDivider2() {
  return Divider(color: secondaryColor, indent: 85, height: 0,);
}

Widget loader() {
  if (Platform.isIOS) {
    return Center(
      child: CupertinoActivityIndicator(color: primaryColor,),
    );
  } else {
    return Center(
      child: CircularProgressIndicator(color: primaryColor,),
    );
  }
}

Future loadingIn(BuildContext context) {
  Utils().closeKeyboard(context);
  return showDialog(
    barrierDismissible: false,
    context: context,
    builder: (BuildContext context) {
      return SimpleDialog(
        elevation: 0.0,
        backgroundColor: Colors.transparent,
        children: [
          loader(),
        ],
      );
    },
  );
}

Widget authLoader() {
  if (Platform.isIOS) {
    return Center(
      child: CupertinoActivityIndicator(color: whiteColor,),
    );
  } else {
    return Center(
      child: CircularProgressIndicator(color: whiteColor,),
    );
  }
}

Widget refreshIndicator({required Widget child, required Future<void> Function() onRefresh , ScrollController? scrollController}) {
  return Platform.isIOS ? CustomScrollView(
    physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
    controller: scrollController,
    slivers: [
      CupertinoSliverRefreshControl(
        onRefresh: onRefresh,
      ),
      SliverList(
          delegate: SliverChildBuilderDelegate((BuildContext context, int index) {
            if (index >= 1) {
              return null;
            } else {
              return child;
            }
          }
        )
      )
    ],
  ) : RefreshIndicator(
    color: primaryColor,
    onRefresh: onRefresh,
    child: SingleChildScrollView(
      controller: scrollController,
      physics: const ScrollPhysics(),
      child: child,
    ),
  );
}

Widget simpleRefreshIndicator({required Widget child, required Future<void> Function() onRefresh}) {
  return RefreshIndicator(
    color: primaryColor,
    onRefresh: onRefresh,
    child: child,
  );
}

Widget customText(String text, {required double fontSize, required Color color, FontStyle fontStyle = FontStyle.normal,
  FontWeight fontWeight = FontWeight.normal, TextAlign textAlign = TextAlign.center, List<Shadow>? shadows,
  TextDecoration textDecoration = TextDecoration.none, TextOverflow textOverflow = TextOverflow.clip,}) {
  return Builder(
    builder: (BuildContext context) {
      if (Platform.isIOS) {
        return DefaultTextStyle(
          overflow: textOverflow,
          style: GoogleFonts.roboto(
            color: color,
            shadows: shadows,
            fontSize: fontSize,
            fontStyle: fontStyle,
            fontWeight: fontWeight,
            decoration: textDecoration,
          ),
          child: Text(
            text,
            textAlign: textAlign,
            textScaler: MediaQuery.textScalerOf(context),
          ),
        );
      } else {
        return Text(
          text,
          textAlign: textAlign,
          overflow: textOverflow,
          textScaler: MediaQuery.textScalerOf(context),
          style: GoogleFonts.roboto(
            color: color,
            shadows: shadows,
            fontSize: fontSize,
            fontStyle: fontStyle,
            fontWeight: fontWeight,
            decoration: textDecoration,
          ),
        );
      }
    },
  );
}

Future<DateTime?> showDatePick(BuildContext context) async {
  DateTime? choix = await showDatePicker(
    context: context,
    initialDatePickerMode: DatePickerMode.day,
    initialDate: DateTime(2000),
    firstDate: DateTime(1920),
    lastDate: DateTime(2100),
    builder: (context, child) {
      return Theme(
        data: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.light(
            primary: primaryColor,
            surface: whiteColor,
          ),
          textButtonTheme: TextButtonThemeData(
            style: TextButton.styleFrom(
              foregroundColor: primaryColor,
            ),
          ),
        ),
        child: child!,
      );
    },
  );
  return choix;
}

Future<DateTime?> showDatePickYear(BuildContext context) async {
  DateTime? choix = await showDatePicker(
    context: context,
    initialDatePickerMode: DatePickerMode.year,
    initialDate: DateTime.now(),
    firstDate: DateTime(1920),
    lastDate: DateTime(2100),
    builder: (context, child) {
      return Theme(
        data: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.light(
            primary: primaryColor,
            surface: whiteColor,
          ),
          textButtonTheme: TextButtonThemeData(
            style: TextButton.styleFrom(
              foregroundColor: primaryColor,
            ),
          ),
        ),
        child: child!,
      );
    },
  );
  return choix;
}

Widget closeKeyBoardOnTap({required BuildContext context, required Widget child}) {
  return GestureDetector(
    onTap: () {
      Utils().closeKeyboard(context);
    },
    child: child,
  );
}
