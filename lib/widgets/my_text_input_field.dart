import 'package:event_app_flutter/constants/constants.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'parse_params.dart';

class MyTextInputField extends StatefulWidget {
  final TextEditingController? controller;
  final String hintText;
  final TextInputType textInputType;
  final int maxLines;
  final int? maxLength;
  final String? Function(String?)? validator;
  final bool isObscure;
  final bool isReadOnly;
  final Widget? suffixIcon;
  final List<String> autofillHints;
  final void Function(String)? onChanged;
  final VoidCallback? onTap;
  const MyTextInputField({super.key, required this.controller, required this.hintText, this.textInputType = TextInputType.text,
    this.maxLines = 1, this.maxLength, this.validator, this.isObscure = false, this.isReadOnly = false, this.suffixIcon,
    this.autofillHints = const [], this.onChanged, this.onTap});

  @override
  State<MyTextInputField> createState() => _MyTextInputFieldState();
}

class _MyTextInputFieldState extends State<MyTextInputField> {

  bool isObscure = true;

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return TextFormField(
      onTap: widget.onTap,
      controller: widget.controller,
      contextMenuBuilder: simpleContextMenuBuilder,
      style: GoogleFonts.roboto(
        fontSize: 15.0,
        color: whiteColor,
      ),
      validator: widget.validator,
      onChanged: widget.onChanged,
      keyboardType: widget.textInputType,
      autofillHints: widget.autofillHints,
      decoration: InputDecoration(
        hintText: widget.hintText,
        hintStyle: GoogleFonts.roboto(
          fontSize: 15.0,
          color: whiteColor,
        ),
        filled: true,
        fillColor: secondColor,
        contentPadding: widget.maxLines > 1 ? null : const EdgeInsets.only(top: 5, left: 10),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: secondColor),
          borderRadius: BorderRadius.circular(5.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: primaryColor),
          borderRadius: BorderRadius.circular(5.0),
        ),
        suffixIcon: (widget.isObscure) ? InkWell(
          onTap: () {
            setState(() {
              isObscure = !isObscure;
            });
          },
          child: Icon((!isObscure) ?Icons.visibility :Icons.visibility_off, size: 20.0, color: secondaryColor)
        ) : widget.suffixIcon,
      ),
      maxLines: widget.maxLines,
      readOnly: widget.isReadOnly,
      obscureText: (widget.isObscure) ? isObscure : false,
      maxLength: widget.maxLength,
      cursorColor: whiteColor,
    );
  }
}