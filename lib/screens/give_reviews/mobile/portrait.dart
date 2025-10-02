import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tipapp/config/themes/themes.dart';

import '../../../components/common/core/buttons/rounded_text_button/reusable_button.dart';
import '../../../components/common/core/new_appbar.dart';
import '../../../components/qr_post_scan/profile_image.dart';
import '../../../components/tip_and_review/rating.dart';
import '../../../components/tip_and_review/review_input.dart';
import '../../../state/tip/tip_bloc.dart';

class Portrait extends StatelessWidget {
  const Portrait({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TipBloc, TipState>(
      buildWhen: (previous, current) =>
          previous.reviewController != current.reviewController ||
          previous.reviewImageUrl != current.reviewImageUrl,
      builder: (context, tipState) {
        bool isImageSelected = tipState.reviewImageUrl != null &&
            tipState.reviewImageUrl!.isNotEmpty;

        return Scaffold(
          backgroundColor: AppColors.systemWhite,
          appBar: const PreferredSize(
            preferredSize: Size.fromHeight(140),
            child: CustomAppBarRow(),
          ),
          body: const SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(height: 30),
                ProfileImage(),
                SizedBox(height: 35),
                Rating(),
                SizedBox(height: 35),
                ReviewInput(),
              ],
            ),
          ),
          bottomNavigationBar: Padding(
            padding: const EdgeInsets.only(
              bottom: 42.0,
            ),
            child: ReusableNextButton(
              onPressed: () {
                context
                    .read<TipBloc>()
                    .add(OnNextButtonPressed(context: context));
              },
            ),
          ),
        );
      },
    );
  }
}
