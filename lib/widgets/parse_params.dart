import 'dart:io';
import 'package:event_app_flutter/constants/constants.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'custom_widgets.dart';

List<Widget> _simpleSelectionButtons(EditableTextState editableTextState) => [
  _SelectionButton(
    text: 'Coller',
    onPressed: () {
      editableTextState.pasteText(SelectionChangedCause.toolbar);
    },
  ),
  _SelectionButton(
    text: 'Copier',
    onPressed: () {
      editableTextState.copySelection(SelectionChangedCause.toolbar);
    },
  ),
  _SelectionButton(
    text: 'Couper',
    onPressed: () {
      editableTextState.cutSelection(SelectionChangedCause.toolbar);
    },
  ),
  _SelectionButton(
    text: 'Tout sélectionner',
    onPressed: () {
      editableTextState.selectAll(SelectionChangedCause.toolbar);
    },
  ),
  _SelectionButton(
    text: 'Partager',
    onPressed: () {
      editableTextState.shareSelection(SelectionChangedCause.toolbar);
    },
  ),
];


Widget simpleContextMenuBuilder(BuildContext context, EditableTextState editableTextState) {
  var anchors = editableTextState.contextMenuAnchors;
  if (Platform.isIOS) {
    return CupertinoTextSelectionToolbar(
      anchorAbove: anchors.primaryAnchor,
      anchorBelow: anchors.secondaryAnchor == null ? anchors.primaryAnchor : anchors.secondaryAnchor!,
      children: [
        ..._simpleSelectionButtons(editableTextState),
      ],
    );
  } else {
    return TextSelectionToolbar(
      anchorAbove: anchors.primaryAnchor,
      anchorBelow: anchors.secondaryAnchor == null ? anchors.primaryAnchor : anchors.secondaryAnchor!,
      children: [
        ..._simpleSelectionButtons(editableTextState),
      ],
    );
  }
}

class _SelectionButton extends StatelessWidget {
  final String text;
  final void Function() onPressed;
  const _SelectionButton({required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    if (Platform.isIOS) {
      return CupertinoTextSelectionToolbarButton(
        onPressed: onPressed,
        child: customText(text, fontSize: 15.0, color: whiteColor),
      );
    } else {
      return TextSelectionToolbarTextButton(
        onPressed: onPressed,
        padding: const EdgeInsets.all(10),
        child: customText(text, fontSize: 15.0, color: whiteColor),
      );
    }
  }
}