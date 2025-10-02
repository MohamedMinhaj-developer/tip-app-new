import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tipapp/constants/keys.dart';

import '../../../components/common/core/buttons/rounded_text_button/reusable_button.dart';
import '../../../components/common/core/buttons/rounded_text_button/rounded_text_button.dart';
import '../../../components/common/core/buttons/rounded_text_button/variants.dart';
import '../../../components/common/core/custom_checkbox.dart';
import '../../../components/common/core/inputs/custom_input.dart';
import '../../../components/common/core/new_appbar.dart';
import '../../../components/common/core/toast.dart';
import '../../../config/themes/colors.dart';
import '../../../state/tip/tip_bloc.dart';

class Portrait extends StatefulWidget {
  const Portrait({super.key});

  @override
  State<Portrait> createState() => _PortraitState();
}

class _PortraitState extends State<Portrait> {
  String? _selectedCheckbox;

  void _updateSelection(String? selected) {
    setState(() {
      _selectedCheckbox = selected;
    });
  }

  @override
  Widget build(BuildContext context) {
    final arguments =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>? ??
            {};

    return Column(
      children: [
        const CustomAppBarRow(),
        const Text(
          "Payment",
          style: TextStyle(
              fontWeight: FontWeight.w800,
              fontSize: 20,
              color: AppColors.primary),
        ),
        const SizedBox(height: 30),
        Form(
            child: Column(
          children: [
            CustomCheckboxTile(
              title: "Card",
              value: _selectedCheckbox == "Card",
              onChanged: (val) {
                if (val == true) {
                  _updateSelection("Card");
                } else {
                  _updateSelection(null);
                }
              },
            ),
            const SizedBox(height: 6),
            CustomInput(
              hint: "Visa ****6789",
              prefixIcon: SvgPicture.asset(
                "assets/images/svg/Visa.svg",
              ),
            ),
            const SizedBox(height: 12),
            CustomInput(
              hint: "David ****7809",
              prefixIcon: SvgPicture.asset(
                "assets/images/svg/Master.svg",
              ),
            ),
            const SizedBox(height: 16),
            RoundedTextButton(
              "Add a new card",
              textColor: Colors.grey,
              type: ButtonType.secondary,
              onPressed: () {},
              height: 45,
            ),
            const SizedBox(height: 37),
            const Row(
              children: [
                Expanded(
                  child: Divider(
                    color: Colors.grey,
                    thickness: 1,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8.0),
                  child: Text(
                    'OR',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.black,
                    ),
                  ),
                ),
                Expanded(
                  child: Divider(
                    color: Colors.grey,
                    thickness: 1,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 17),
            CustomCheckboxTile(
              title: "Paypal",
              value: _selectedCheckbox == "Paypal",
              onChanged: (val) {
                if (val == true) {
                  _updateSelection("Paypal");
                } else {
                  _updateSelection(null);
                }
              },
            ),
            if (_selectedCheckbox == "Paypal") SizedBox(height: 10),
            if (_selectedCheckbox == "Paypal")
              CustomInput(
                hint: "David ****7809",
                prefixIcon: SvgPicture.asset(
                  "assets/images/svg/Paypal.svg",
                ),
              ),
            const SizedBox(height: 5),
            CustomCheckboxTile(
              title: "Apple Pay",
              value: _selectedCheckbox == "Apple Pay",
              onChanged: (val) {
                if (val == true) {
                  _updateSelection("Apple Pay");
                } else {
                  _updateSelection(null);
                }
              },
            ),
            const SizedBox(height: 5),
            CustomCheckboxTile(
              title: "Samsung Pay",
              value: _selectedCheckbox == "Samsung Pay",
              onChanged: (val) {
                if (val == true) {
                  _updateSelection("Samsung Pay");
                } else {
                  _updateSelection(null);
                }
              },
            ),
          ],
        )),
        SizedBox(height: _selectedCheckbox == "Paypal" ? 6 : 36),
        ReusableNextButton(
          isDisabled: _selectedCheckbox ==
              null, // Enable button only when a checkbox is selected
          title: "Proceed",

          onPressed: _selectedCheckbox != null
              ? () {
                  context.read<TipBloc>().add(OnSubmit(context));
                  context.read<TipBloc>().add(ResetTipInputs());

                  Toast.success(AppLocalizations.of(
                          GlobalKeys.navigatorKey.currentContext!)!
                      .tipSent);

                  Navigator.pushNamed(context, '/feedback-sucsess');
                }
              : null,
        ),
        const SizedBox(height: 32),
      ],
    );
  }
}
