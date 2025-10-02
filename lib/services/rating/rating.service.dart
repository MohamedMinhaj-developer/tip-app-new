import 'package:tipapp/services/core/api.service.dart';
import 'package:tipapp/services/rating/model/rating_summary.dart';
import 'package:tipapp/utils/utils.dart';

export "model/rating_summary.dart";
export "model/rating_distribution.dart";

class RatingService {
  static Future<RatingSummary> getRatingSummary({int page = 0, int limit = 1, bool useCache = true}) async {
    final response = await Cache.preserveJson(
      "rating-summary-$page-$limit",
      () => http.get("/tip-management/ratings-summary?page=$page&limit=$limit", headers: {
        "page": page.toString(),
        "limit": limit.toString(),
      }),
      expiry: const Duration(minutes: 5),
      useCache: useCache,
    );
    if (response == null) return const RatingSummary(overallRating: 0, totalRatings: 0, ratingDistributions: []);
    return RatingSummary.fromJson(response["data"]);
  }
}
