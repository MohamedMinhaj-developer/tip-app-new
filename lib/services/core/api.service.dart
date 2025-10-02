import 'package:flutter/widgets.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:enhanced_http/enhanced_http.dart';
import 'package:enhanced_http/interceptor.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/config/secrets.dart';
import 'package:tipapp/constants/keys.dart';
import 'package:tipapp/services/core/cache.service.dart';

EnhancedHttp http = EnhancedHttp(
  baseURL: Secrets.serverUrl!,
  interceptors: InterceptorOptions(
    error: (res) {
      if (res is Map<String, dynamic>) {
        if (res["data"]?["message"] != null) {
          if (res["options"]?["toast"] == false) {
            if (res["options"]?["returnError"] == true)
              return res["data"]["message"];
            return null;
          }
          Toast.error(res["data"]["message"]);
          if (res["options"]?["returnError"] == true)
            return res["data"]["message"];
        }
      } else {
        // BuildContext? context = GlobalKeys.navigatorKey.currentContext;
        // if (context != null) {
        //   Toast.error(AppLocalizations.of(context)?.justPatchingThingsUp ?? '');
        // } else {
        //   Toast.error('An unknown error occurred');
        // }
      }
    },
    headers: () async {
      final String? accessToken = await CacheService.getAPIAccessToken();
      return {
        'Authorization': 'Bearer $accessToken',
      };
    },
  ),
);
