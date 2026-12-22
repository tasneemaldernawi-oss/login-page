import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

//shows a translated message at the bottom of the screen
void showAppMessage(BuildContext context, String key) {
  //the part of the page that shows the message
  ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text(context.tr(key))));
}
