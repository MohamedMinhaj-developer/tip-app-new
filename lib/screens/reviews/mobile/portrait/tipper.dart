import 'package:flutter/material.dart';
import 'package:tipapp/components/reviews/tipper/tipper.dart';
import 'package:tipapp/constants/constants.dart';

class Tipper extends StatelessWidget {
  const Tipper({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        SizedBox(height: 10),
        PageTitle(),
        SizedBox(height: 30),
        InfiniteScrollView(),
        SizedBox(height: universalPadding),
      ],
    );
  }
}
