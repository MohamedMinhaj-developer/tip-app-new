import 'package:flutter/material.dart';
import 'package:tipapp/components/qr_post_scan/profile_image.dart';

import '../../../components/common/core/new_appbar.dart';
import '../../../components/tips/tip_section.dart';
import '../../../config/themes/colors.dart';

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
            child: const IntrinsicHeight(
              child: Column(
                children: [
                  CustomAppBarRow(),
                  SizedBox(height: 20),
                  ProfileImage(),
                  SizedBox(height: 12),
                  Text(
                    "Tip my service",
                    style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                        color: AppColors.primary),
                  ),
                  SizedBox(height: 25),
                  TipSection(),
                  SizedBox(height: 32),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
