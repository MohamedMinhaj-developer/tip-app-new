import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'invoice.g.dart';

@JsonSerializable()
class Invoice extends Equatable {
  final int id;
  final String userId;
  final String paymentMethod;
  final double totalAmount;
  final bool status;
  final DateTime createdAt;
  final DateTime updatedAt;

  const Invoice({
    required this.id,
    required this.userId,
    required this.paymentMethod,
    required this.totalAmount,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Invoice.fromJson(Map<String, dynamic> json) => _$InvoiceFromJson(json);

  Map<String, dynamic> toJson() => _$InvoiceToJson(this);

  Invoice copyWith({
    int? id,
    String? userId,
    String? paymentMethod,
    double? totalAmount,
    bool? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) =>
      Invoice(
        id: id ?? this.id,
        userId: userId ?? this.userId,
        paymentMethod: paymentMethod ?? this.paymentMethod,
        totalAmount: totalAmount ?? this.totalAmount,
        status: status ?? this.status,
        createdAt: createdAt ?? this.createdAt,
        updatedAt: updatedAt ?? this.updatedAt,
      );

  @override
  List<Object?> get props => [
        id,
        userId,
        paymentMethod,
        totalAmount,
        status,
        createdAt,
        updatedAt,
      ];
}
