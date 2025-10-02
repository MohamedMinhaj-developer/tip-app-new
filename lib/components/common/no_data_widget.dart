import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class NoDataWidget extends StatelessWidget {
  final String? message;
  final String imagePath;
  final double width;
  final double height;

  const NoDataWidget({
    super.key,
    this.message,
    this.imagePath = 'assets/images/nodata.png',
    this.width = 520.0,
    this.height = 220.0,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            imagePath,
            width: width,
            height: height,
          ),
          const SizedBox(height: 10),
          Text(
            message ?? AppLocalizations.of(context)!.noDataAvailable,
            style: Theme.of(context).textTheme.bodySmall!.copyWith(
                  color: Colors.blueGrey,
                ),
          ),
        ],
      ),
    );
  }
}
