import 'package:tipapp/services/invoice/model/invoice.dart';

class CreateInvoiceResponse {
  final Invoice invoice;
  final double balance;

  const CreateInvoiceResponse({
    required this.invoice,
    required this.balance,
  });

  factory CreateInvoiceResponse.fromJson(Map<String, dynamic> json) => CreateInvoiceResponse(
        invoice: Invoice.fromJson(json['invoice']),
        balance: json['balance'] != null ? double.parse(json['balance']) : 0.0,
      );
}
