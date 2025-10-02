import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tipapp/config/themes/themes.dart';

import '../../../components/common/core/buttons/rounded_text_button/reusable_button.dart';
import '../../../components/common/core/new_appbar.dart';

class Portrait extends StatelessWidget {
  const Portrait({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return SingleChildScrollView(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: constraints.maxHeight,
            ),
            child: IntrinsicHeight(
              child: Column(
                children: [
                  const CustomAppBarRow(),
                  const SizedBox(height: 110),
                  CircleAvatar(
                    backgroundColor: AppColors.systemBlueColorForTipper,
                    radius: 55,
                    child: SvgPicture.asset("assets/images/svg/check-mark.svg"),
                  ),
                  const SizedBox(height: 47),
                  const Text(
                    "Thank You!",
                    style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.w800,
                      color: AppColors.grayMedium,
                    ),
                  ),
                  const SizedBox(height: 17),
                  const Text(
                    "Thank you for using \nthe tipping app!",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(
                    height: Platform.isIOS &&
                            MediaQuery.of(context).size.height > 800
                        ? 20
                        : 39,
                  ),
                  ReusableNextButton(
                    title: "Back to Home",
                    onPressed: () {
                      Navigator.pushNamed(context, '/home');
                    },
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
