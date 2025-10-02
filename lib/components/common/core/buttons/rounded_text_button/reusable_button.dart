import 'package:flutter/material.dart';
import 'package:tipapp/components/common/core/buttons/rounded_text_button/variants.dart';

import '../../../../../config/themes/colors.dart';
import 'rounded_text_button.dart';

class ReusableNextButton extends StatelessWidget {
  final String title;
  final VoidCallback? onPressed;
  final bool isDisabled; // New parameter for disabled state
  final Color color;

  const ReusableNextButton({
    super.key,
    this.title = 'Next',
    this.onPressed,
    this.isDisabled = false, // Default to not disabled
    this.color = AppColors.systemBlueColorForTipper, // Default to systemGreen
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    return SizedBox(
      width: screenWidth * 0.9, // Adjust width relative to screen size
      height: 52.0, // Set default height

      child: RoundedTextButton(
        title, // Set button title

        onPressed: isDisabled ? () {} : (onPressed ?? () {}),
        type: ButtonType.primary, // Button style

        textStyle: Theme.of(context).textTheme.displaySmall?.copyWith(
              fontSize: 20, // Optional style customization
              // fontWeight: FontWeight.bold,
              color: isDisabled
                  ? Colors.grey // Change text color when disabled
                  : null, // Use default color if enabled
            ),

        borderRadius: BorderRadius.circular(8.0), // Rounded corners
        padding: EdgeInsets.zero, // Remove internal padding
        color: isDisabled
            ? Colors.grey.withOpacity(0.5) // Set background color when disabled
            : color, // Use default background color if enabled
      ),
    );
  }
}
