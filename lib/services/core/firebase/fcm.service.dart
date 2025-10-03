import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/components/common/core/push_notification.dart';
import 'package:tipapp/constants/keys.dart';
import 'package:tipapp/services/core/cache.service.dart';

class FCMService {
  static final PushNotificationSnackBar _notificationSnackBar =
      PushNotificationSnackBar();

  @pragma('vm:entry-point')
  static Future<void> _firebaseMessagingBackgroundHandler(
      RemoteMessage message) async {
    if (kDebugMode) {
      print("Handling a background message: ${message.notification?.title}");
    }
  }

  static Future<String?> _getTokenWithRetry(int maxRetries) async {
    for (int attempt = 0; attempt <= maxRetries; attempt++) {
      try {
        final token = await FirebaseMessaging.instance.getToken();
        return token;
      } catch (e, stackTrace) {
        if (kDebugMode) {
          print('FCM getToken attempt ${attempt + 1} failed: $e');
          print('Stack trace: $stackTrace');
        }

        // If this is the last attempt, rethrow the error
        if (attempt == maxRetries) {
          rethrow;
        }

        // Wait before retrying (exponential backoff)
        await Future.delayed(Duration(milliseconds: 1000 * (attempt + 1)));
      }
    }
    return null;
  }

  static Future initialize() async {
    try {
      FirebaseMessaging.onBackgroundMessage(
          _firebaseMessagingBackgroundHandler);
      FirebaseMessaging messaging = FirebaseMessaging.instance;
      await FirebaseMessaging.instance.setAutoInitEnabled(true);
      NotificationSettings settings = await messaging.requestPermission(
        alert: true,
        announcement: false,
        badge: true,
        carPlay: false,
        criticalAlert: false,
        provisional: false,
        sound: true,
      );
      if (settings.authorizationStatus == AuthorizationStatus.authorized) {
        try {
          // Try to get token with retry logic
          final token = await _getTokenWithRetry(3);

          if (kDebugMode) {
            print('firebase Token//////////// $token');
          }

          if (token != null) {
            await CacheService.setFCMToken(token);
          }
        } catch (e, stackTrace) {
          if (kDebugMode) {
            print('Failed to get FCM token after retries: $e');
            print('Stack trace: $stackTrace');
          }
          // Continue with initialization even if token retrieval fails
        }
      } else {
        if (kDebugMode) {
          print('User declined or has not accepted permission');
        }
      }

      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        _notificationSnackBar.show(
          title: message.notification?.title ?? "",
          description: message.notification?.body ??
              AppLocalizations.of(GlobalKeys.navigatorKey.currentContext!)!
                  .youReceivedANewNotification,
          durationInSecond: 5,
        );
      });

      FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {});

      messaging.onTokenRefresh.listen((newToken) async {
        final token = await CacheService.getFCMToken();
        if (newToken != token) {
          CacheService.setFCMToken(newToken);
        }
      });
    } catch (e, stackTrace) {
      if (kDebugMode) {
        print('FCMService initialization failed: $e');
        print('Stack trace: $stackTrace');
      }
      // Don't let FCM initialization errors crash the app
    }
  }
}
