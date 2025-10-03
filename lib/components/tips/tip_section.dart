import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/state/tip/tip_bloc.dart';
import 'package:tipapp/utils/utils.dart';

import '../../config/themes/colors.dart';
import '../../routes/routes.dart';
import '../common/core/buttons/rounded_text_button/variants.dart';

class TipSection extends StatefulWidget {
  const TipSection({super.key});

  @override
  State<TipSection> createState() => _TipSectionState();
}

class _TipSectionState extends State<TipSection> {
  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    _controller.text =
        context.read<TipBloc>().state.tipAmount.toStringAsFixed(2);
    super.initState();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textScaleFactor = MediaQuery.of(context).textScaleFactor;
    final containerHeight = textScaleFactor > 1.0 ? 230.0 : 192.0;
    final smallScreenHeight = textScaleFactor > 1.0 ? 80.0 : 100.0;
    final mediumScreenHeight = textScaleFactor > 1.0 ? 120.0 : 130.0;
    final largeScreenHeight = textScaleFactor > 1.0 ? 180.0 : 250.0;

    double getSizedBoxHeight() {
      if (Platform.isIOS) {
        if (MediaQuery.of(context).size.height < 667) {
          return 100.0; // Small screen
        } else if (MediaQuery.of(context).size.height < 736) {
          return 180.0; // Medium screen
        } else {
          return 220.0; // Large screen
        }
      } else {
        return 230.0; // Android
      }
    }

    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
            width: screenWidth,
            height: containerHeight,
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 255, 255, 255),
              border: Border.all(
                color: Colors.black.withOpacity(0.3),
                width: 1.0,
              ),
              borderRadius: const BorderRadius.all(Radius.circular(16)),
            ),
            child: Column(
              children: [
                const SizedBox(height: 35),
                Text(
                  AppLocalizations.of(context)!.amount,
                  style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                        fontSize: 13,
                        color: const Color.fromARGB(255, 0, 0, 0),
                      ),
                ),
                BlocConsumer<TipBloc, TipState>(
                  buildWhen: (previous, current) =>
                      previous.tipAmount != current.tipAmount,
                  listener: (context, state) {
                    _controller.text = state.tipAmount.toStringAsFixed(2);
                  },
                  builder: (context, state) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10.0,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: () =>
                                context.read<TipBloc>().add(OnMinusTipAmount()),
                            child: const CircleAvatar(
                              backgroundColor:
                                  AppColors.systemBlueColorForTipper,
                              radius: 31,
                              child: Icon(Icons.remove,
                                  color: AppColors.systemWhite),
                            ),
                          ),
                          const SizedBox(width: universalPadding),
                          Expanded(
                            child: CustomInput(
                              controller: _controller,
                              textAlign: TextAlign.center,
                              textStyle: Theme.of(context)
                                  .textTheme
                                  .bodyMedium!
                                  .copyWith(
                                    fontWeight: FontWeight.w300,
                                    fontSize: 42.0 * responsiveScaleFactor,
                                    color: Colors.black,
                                  ),
                              filled: false,
                              enabledBorder: const OutlineInputBorder(
                                borderSide:
                                    BorderSide(color: AppColors.systemWhite),
                              ),
                              cursorColor: Colors.black,
                              keyboardType:
                                  const TextInputType.numberWithOptions(
                                decimal: true,
                                signed: false,
                              ),
                              inputFormatters: [decimalPointFormatter(2)],
                              onChange: (value) {
                                // Update the Bloc state as the user types
                                if (value.isNotEmpty) {
                                  final amount = double.tryParse(value) ?? 0.0;
                                  // Ensure the amount is not negative
                                  if (amount >= 0) {
                                    context
                                        .read<TipBloc>()
                                        .add(SetTipAmount(amount));
                                  } else {
                                    // If negative, set to 0
                                    context
                                        .read<TipBloc>()
                                        .add(SetTipAmount(0.0));
                                    _controller.text = '0.00';
                                  }
                                }
                              },
                              onTapOutside: (e) {
                                FocusScope.of(context).unfocus();
                                final amount =
                                    double.tryParse(_controller.text) ?? 0.0;
                                // Ensure the amount is not negative
                                final validAmount = amount >= 0 ? amount : 0.0;
                                context
                                    .read<TipBloc>()
                                    .add(SetTipAmount(validAmount));
                                _controller.text =
                                    validAmount.toStringAsFixed(2);
                              },
                              // Add focus node to detect when the field is focused
                              onTap: () {
                                // Show keyboard when tapped
                                FocusScope.of(context).requestFocus();
                              },
                            ),
                          ),
                          const SizedBox(width: universalPadding),
                          GestureDetector(
                            onTap: () =>
                                context.read<TipBloc>().add(OnPlusTipAmount()),
                            child: const CircleAvatar(
                              backgroundColor:
                                  AppColors.systemBlueColorForTipper,
                              radius: 31,
                              child:
                                  Icon(Icons.add, color: AppColors.systemWhite),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                Text(
                  AppLocalizations.of(context)!.aed,
                  style: Theme.of(context).textTheme.headlineMedium!.copyWith(
                      fontSize: 13, color: const Color.fromARGB(255, 0, 0, 0)),
                ),
                // Padding(
                //   padding:
                //       const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                //   child: Row(
                //     mainAxisAlignment: MainAxisAlignment.end,
                //     children: [
                //       GestureDetector(
                //         onTap: () {
                //           // Focus on the text field to allow custom input
                //           FocusScope.of(context).requestFocus();
                //         },
                //         child: Tooltip(
                //           message: 'Enter custom amount',
                //           child: Icon(Icons.edit, color: AppColors.primary),
                //         ),
                //       ),
                //     ],
                //   ),
                // )
              ],
            ),
          ),
          // Improved spacing between the tip amount card and the button
          const SizedBox(height: 40),
          SizedBox(
            width: 350,
            child: BlocBuilder<TipBloc, TipState>(
              buildWhen: (previous, current) =>
                  previous.tipAmount != current.tipAmount,
              builder: (context, state) {
                String buttonTitle = state.tipAmount == 0
                    ? AppLocalizations.of(context)!.skip
                    : AppLocalizations.of(context)!.submit;

                Color backgroundColor = state.tipAmount == 0
                    ? AppColors.systemWhite
                    : AppColors.systemBlueColorForTipper;
                Color fontColor = state.tipAmount == 0
                    ? AppColors.systemBlueColorForTipper
                    : AppColors.systemWhite;

                return RoundedTextButton(
                  height: 48,
                  buttonTitle,
                  hasBlackBorder: true,
                  onPressed: () {
                    final tipAmount = double.tryParse(_controller.text) ?? 0.0;

                    final currentState = context.read<TipBloc>().state;

                    context.read<TipBloc>().add(SetTipAmount(tipAmount));

                    if (tipAmount == 0) {
                      context.read<TipBloc>().add(OnSubmit(context));
                      context.read<TipBloc>().add(ResetTipInputs());
                      Toast.success(AppLocalizations.of(
                              GlobalKeys.navigatorKey.currentContext!)!
                          .feedbackSent);
                      Navigator.pushNamed(
                        context,
                        Routes.feedackSucsess,
                      );
                    } else {
                      Navigator.pushNamed(
                        context,
                        Routes.payment,
                        arguments: {
                          'tipAmount': tipAmount,
                        },
                      );
                    }
                  },
                  textStyle: Theme.of(context).textTheme.headlineMedium,
                  color: backgroundColor,
                  textColor: fontColor,
                  type: ButtonType.secondary,
                  // loading: state.isSubmitting,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
