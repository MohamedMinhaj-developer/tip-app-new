import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/constants/constants.dart';

enum UserRole {
  SERVICE_PROVIDER("sp"),
  TIPPER("tp"),
  BOTH("both"),
  NOT_REGISTERED("not_registered"),
  UNKNOWN("unknown");

  const UserRole(this.text);

  String localizedValue() {
    if (text == UserRole.SERVICE_PROVIDER.text) {
      return AppLocalizations.of(GlobalKeys.navigatorKey.currentContext!)!.serviceProvider;
    } else if (text == UserRole.TIPPER.text) {
      return AppLocalizations.of(GlobalKeys.navigatorKey.currentContext!)!.tipper;
    }
    return text;
  }

  final String text;
}