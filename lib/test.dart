import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class NewMyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DatePickerDropdown(),
    );
  }
}

class DatePickerDropdown extends StatefulWidget {
  @override
  _DatePickerDropdownState createState() => _DatePickerDropdownState();
}

class _DatePickerDropdownState extends State<DatePickerDropdown> {
  DateTime selectedDate = DateTime.now();
  bool showPicker = false;

  void _toggleDatePicker() {
    setState(() {
      showPicker = !showPicker;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Cupertino Date Picker Dropdown")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            GestureDetector(
              onTap: _toggleDatePicker,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "${selectedDate.toLocal()}"
                          .split(' ')[0], // Show selected date
                      style: TextStyle(fontSize: 16),
                    ),
                    Icon(Icons.calendar_month_outlined),
                  ],
                ),
              ),
            ),
            if (showPicker)
              Container(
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
                        initialDateTime: selectedDate,
                        minimumDate: DateTime(2000),
                        maximumDate: DateTime(2100),
                        onDateTimeChanged: (DateTime newDate) {
                          setState(() {
                            selectedDate = newDate;
                          });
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
          ],
        ),
      ),
    );
  }
}
