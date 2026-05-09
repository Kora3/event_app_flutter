import 'package:event_app_flutter/constants/constants.dart';
import 'package:event_app_flutter/utils/utils.dart';
import 'package:event_app_flutter/widgets/custom_widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyDropDown extends StatefulWidget {
  final String title;
  final String? value;
  final List<String> items;
  final ValueChanged<String?> onChoose;
  final bool isExpanded;
  final Map<String, dynamic>? data;
  const MyDropDown({super.key, required this.title, this.value, required this.items, required this.onChoose,
    this.isExpanded = false, this.data});

  @override
  State<MyDropDown> createState() => _MyDropDownState();
}

class _MyDropDownState extends State<MyDropDown> {

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return DropdownButtonHideUnderline(
      child: ButtonTheme(
        alignedDropdown: true,
        child: DropdownButton<String>(
          hint: customText(widget.title, fontSize: 15.0, color: whiteColor),
          value: widget.value,
          style: GoogleFonts.roboto(
            fontSize: 15.0,
            color: whiteColor,
          ),
          items: widget.items.map((e) {
            return DropdownMenuItem(
              value: e,
              child: customText((widget.data == null) ? e : widget.data![e], fontSize: 15.0, color: whiteColor),
            );
          }).toList(),
          isExpanded: widget.isExpanded,
          onChanged: widget.onChoose,
        ),
      ),
    );
  }
}
