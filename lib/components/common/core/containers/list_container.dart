import 'package:flutter/material.dart';

class ListContainer extends StatelessWidget {
  final Widget child;
  const ListContainer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(22), topRight: Radius.circular(22)),
      ),
      child: child,
    );
  }
}
