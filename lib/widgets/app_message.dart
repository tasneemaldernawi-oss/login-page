import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

//shows a translated message at the bottom of the screen
void showAppMessage(BuildContext context, String key) {
  ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text(context.tr(key))));
}
