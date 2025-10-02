import 'package:flutter/material.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/utils/utils.dart';

class TwoToneContainer extends StatelessWidget {
  final Widget child;
  const TwoToneContainer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          stops: [0.6 / responsiveScaleFactor, 0.6 / responsiveScaleFactor, 1],
          colors: const [AppColors.background, Colors.white, Colors.white],
        ),
      ),
      child: child,
    );
  }
}
