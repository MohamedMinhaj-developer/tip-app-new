import 'package:tipapp/constants/system.dart';
import 'package:tipapp/services/core/api.service.dart';
import 'package:tipapp/services/tip/model/tip.dart';
import 'package:tipapp/services/user/model/user.dart';
import 'package:tipapp/types/types.dart';

export "model/tip.dart";

class TipService {
  static Future<Tip?> createTip({
    required String? tipperID,
    String? serviceProviderID,
    required String date,
    required int? rating,
    required String? comment,
    required double? amount,
    Currency currency = Currency.AED,
    String? reviewImageUrl,
  }) async {
    final response = await http.post("/tip-management", payload: {
      "TipperID": tipperID,
      "ServiceProviderID": serviceProviderID,
      "Amount": amount,
      "TipDate": date,
      "Review": comment,
      "Rating": rating,
      "Currency": currency.name,
      "FeedBackPictureURL": reviewImageUrl,
    });
    return response != null ? Tip.fromJson(response["data"]) : null;
  }

  static Future<Tip?> addComment(int id, String comment,
      {String? reviewImageUrl}) async {
    final response =
        await http.patch("/tip-management/$id/add-comment", payload: {
      "comment": comment,
      "FeedBackPictureURL": reviewImageUrl,
    });
    return response != null ? Tip.fromJson(response["data"]) : null;
  }

  static Future<PaginatedResponse<Tip>> getTipList(int page, int limit,
      {UserRole role = UserRole.TIPPER}) async {
    final response = await http.get(
        "/tip-management/${role == UserRole.SERVICE_PROVIDER ? "service-provider" : "tipper"}?page=$page&limit=$limit");
    if (response != null &&
        response['data'] != null &&
        response['data'] is Map<String, dynamic>) {
      return PaginatedResponse<Tip>.fromJson(response['data'], Tip.fromJson);
    }
    return PaginatedResponse<Tip>(items: const []);
  }
}
