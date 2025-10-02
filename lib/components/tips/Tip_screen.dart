import 'package:flutter/material.dart';

class TipScreen extends StatefulWidget {
  @override
  _TipScreenState createState() => _TipScreenState();
}

class _TipScreenState extends State<TipScreen> {
  Map<String, dynamic>? paymentIntentData;

  final TextEditingController amountController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Tip Payment')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: amountController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Enter Tip Amount',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                double amount = double.parse(amountController.text) * 100;
              },
              child: Text('Pay Tip'),
            ),
          ],
        ),
      ),
    );
  }

  Future<Map<String, dynamic>> createPaymentIntent(
      int amount, String currency) async {
    return {
      'client_secret': 'demo-secret',
    };
  }
}
