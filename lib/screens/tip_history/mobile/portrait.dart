import 'package:flutter/material.dart';
import 'package:tipapp/components/tip_history/tip_history.dart';

class Portrait extends StatelessWidget {
  const Portrait({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        SizedBox(height: 30),
        TipsSent(),
        SizedBox(height: 30),
        InfiniteScrollView(),
      ],
    );
  }
}
