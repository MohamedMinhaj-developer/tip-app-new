import 'package:flutter/material.dart';
import 'package:tipapp/components/how_it_works/how_it_works.dart';

import '../../../components/common/core/new_appbar2.dart';

class Portrait extends StatelessWidget {
  const Portrait({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        CustomAppBarRow2(),
        SizedBox(height: 30),
        PageTitle(),
        SizedBox(height: 30),
        Carousel(),
        SizedBox(height: 30),
      ],
    );
  }
}
