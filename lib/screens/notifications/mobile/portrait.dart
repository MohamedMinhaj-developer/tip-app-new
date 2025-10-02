import 'package:flutter/material.dart';
import 'package:tipapp/components/notifications/notifications.dart';

class Portrait extends StatelessWidget {
  const Portrait({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        SizedBox(height: 10),
        PageTitle(),
        SizedBox(height: 30),
        InfiniteScrollView(),
        SizedBox(height: 30),
      ],
    );
  }
}
