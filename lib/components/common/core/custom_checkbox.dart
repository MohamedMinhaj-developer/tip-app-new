import 'package:flutter/material.dart';

class CustomCheckboxTile extends StatelessWidget {
  final String title;
  final bool? value;
  final ValueChanged<bool?>? onChanged;
  final TextStyle? textStyle;
  final ListTileControlAffinity controlAffinity;

  const CustomCheckboxTile({
    Key? key,
    required this.title,
    required this.value,
    required this.onChanged,
    this.textStyle,
    this.controlAffinity = ListTileControlAffinity.leading,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      title: Text(
        title,
        style: textStyle ??
            const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w800,
              color: Colors.black,
            ),
      ),
      value: value,
      onChanged: onChanged,
      controlAffinity: controlAffinity,
      contentPadding: EdgeInsets.zero,
    );
  }
}
