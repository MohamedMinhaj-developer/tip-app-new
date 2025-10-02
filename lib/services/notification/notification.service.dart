import 'package:tipapp/services/core/api.service.dart';
import 'package:tipapp/services/core/cache.service.dart';
import 'package:tipapp/services/notification/model/notification.dart';
import 'package:tipapp/types/server_data.dart';

import '../../utils/misc.dart';

export 'model/notification.dart';

class NotificationService {
  static Future registerDevice(String userId) async {
    final token = await CacheService.getFCMToken();
    if (token == null) {
      return;
    }
    final deviceInfo = await getDeviceInfo();
    await http.post("/device-info", payload: {
      'token': token,
      'deviceUniqueId': deviceInfo.deviceId,
      'deviceType': deviceInfo.deviceType,
      'UserID': userId,
    });
  }

  static Future<PaginatedResponse<NotificationItem>> getNotifications(
      int page, int limit) async {
    try {
      // Set a timeout for the network request
      final response = await http
          .get("/notifications?page=$page&limit=$limit")
          .timeout(Duration(seconds: 10));

      // Log the entire response for debugging purposes
      print('Response received: $response');

      // Check if the response is valid and contains 'data' key
      if (response != null) {
        if (response.containsKey('data')) {
          if (response['data'] is Map<String, dynamic>) {
            // If data exists and is a Map, process it
            return PaginatedResponse<NotificationItem>.fromJson(
                response['data'], NotificationItem.fromJson);
          } else {
            print('Error: Response data is not a Map<String, dynamic>');
          }
        } else {
          print('Error: Response does not contain "data" key');
        }
      } else {
        print('Error: Response is null');
      }

      // If any of the above checks fail, return an empty list
      return PaginatedResponse<NotificationItem>(items: const []);
    } catch (e) {
      // Catch any other errors, like network issues or unexpected exceptions
      print('Error fetching notifications: $e');
      return PaginatedResponse<NotificationItem>(items: const []);
    }
  }

  static Future<void> markAllAsRead() {
    return http.patch("/notifications/mark-all-read");
  }
}
