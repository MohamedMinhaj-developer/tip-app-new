import 'package:flutter/material.dart';
import 'package:tipapp/constants/constants.dart';

import 'content.dart';

void openRoleSwitchSheet() {
  showModalBottomSheet(
    context: GlobalKeys.navigatorKey.currentContext!,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (BuildContext context) {
      return const RoleSwitchContent();
    },
  );
}