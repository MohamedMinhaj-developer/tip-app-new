import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/services/tip/tip.service.dart';

class TipWidget extends StatelessWidget {
  final Tip tip;

  const TipWidget({super.key, required this.tip});

  @override
  Widget build(BuildContext context) {
    // Display the widget only if tip.amount > 0
    if (tip.amount <= 0) {
      return const SizedBox
          .shrink(); // Return an empty widget if the condition is not met
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 45,
            width: 45,
            child: CustomNetworkImage(
              url: tip.tipper!.profilePictureURL,
              radius: BorderRadius.circular(25.0),
              placeholder: Image.asset('assets/images/profile.png'),
              size: 45,
            ),
          ),
          const SizedBox(width: 15.0), // Spacing between the photo and the name
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SizedBox(
                      width: 190,
                      child: Text(
                        tip.tipper!.fullName(),
                        style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                    Text(
                      '${Currency.AED.name} ${tip.amount.toStringAsFixed(2)}', // Ensure amount is formatted correctly
                      style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),
                const SizedBox(height: 5.0),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(DateFormat('dd.MM.yy').format(tip.createdAt),
                      style: Theme.of(context).textTheme.bodySmallSecondary),
                ),
                const SizedBox(height: 8.0),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
