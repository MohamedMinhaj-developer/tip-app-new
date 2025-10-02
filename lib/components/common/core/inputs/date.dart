import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:tipapp/components/common/common.dart';

import '../../../../utils/formatters.dart';

class DateInput extends StatefulWidget {
  final TextEditingController? controller;
  final String? initial;
  final Function(String)? onDateSelect;
  final String placeholder;
  final String? hint;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final bool readOnly;
  final FloatingLabelBehavior? floatingLabelBehavior;
  final String? Function(String?)? validator;
  final bool disableFutureDates;
  const DateInput(
      {super.key,
      this.initial,
      this.controller,
      this.onDateSelect,
      required this.placeholder,
      this.hint,
      this.prefixIcon,
      this.suffixIcon,
      this.readOnly = false,
      this.floatingLabelBehavior,
      this.validator,
      this.disableFutureDates = false});

  @override
  State<DateInput> createState() => _DateInputState();
}

class _DateInputState extends State<DateInput> {
  DateTime selectedDate = DateTime.now();
  bool showPicker = false;

  void _toggleDatePicker() {
    setState(() {
      showPicker = !showPicker;
    });
  }

  @override
  Widget build(BuildContext context) {
    String? date = widget.initial;
    return Column(
      children: [
        CustomInput(
          controller: widget.controller,
          placeholder: widget.placeholder,
          hint: widget.hint,
          prefixIcon: widget.prefixIcon,
          suffixIcon: widget.suffixIcon,
          onTap: () {
            _toggleDatePicker();
            // String? date = initial;
            // if (date != null && date.isNotEmpty && date.split("-").first.length != 4) {
            //   date = date.split("-").reversed.join("-");
            // }
            // showDatePicker(
            //   context: context,
            //   initialDate: date == null || date.isEmpty ? DateTime.now() : DateTime.parse(date),
            //   firstDate: DateTime(1500),
            //   lastDate: disableFutureDates ? DateTime.now() : DateTime(3000),
            // ).then((date) {
            //   if (date != null) {
            //     final parsed = date.toString().substring(0, 10);
            //     onDateSelect?.call(parsed);
            //     if (controller != null) {
            //       controller!.text = parsed;
            //     }
            //   }
            // });
          },
          readOnly: widget.readOnly,
          isDatePicker: true,
          floatingLabelBehavior: widget.floatingLabelBehavior,
        ),
        if (showPicker)
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Container(
              height: 200,
              width: double.maxFinite,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Column(
                children: [
                  Expanded(
                    child: CupertinoDatePicker(
                      mode: CupertinoDatePickerMode.date,
                      initialDateTime: date == null || date.isEmpty
                          ? DateTime.now()
                          : DateTime.parse(date),
                      minimumDate: DateTime(1920),
                      maximumDate: DateTime.now(),
                      // maximumDate:
                      //     DateTime.now().subtract(Duration(days: 365 * 18)),
                      onDateTimeChanged: (DateTime newDate) {
                        print('DateTime////////////$newDate');

                        setState(() {
                          widget.controller!.text = formatDate(newDate);
                        });

                        // setState(() {
                        //   selectedDate = newDate;
                        // });
                      },
                    ),
                  ),
                  CupertinoButton(
                    child: const Text("Done"),
                    onPressed: () {
                      setState(() {
                        showPicker = false;
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
