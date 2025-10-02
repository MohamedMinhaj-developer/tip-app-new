import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/services/notification/notification.service.dart';
import 'package:tipapp/utils/utils.dart';

class NotificationWidget extends StatelessWidget {
  final NotificationItem? notification;
  final Function(NotificationItem) onTap;

  const NotificationWidget({
    super.key,
    required this.notification,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onTap(notification!),
      child: Column(
        children: [
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 25,
                  backgroundColor: AppColors.systemRedcolor,
                  child: ClipOval(
                    child: CustomNetworkImage(
                      url: notification!.tipperProfilePictureUrl,
                      fit: BoxFit.cover,
                      placeholder: Image.asset(
                        'assets/images/profile.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 6),
                        child: Text(
                          notification?.title ?? "",
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium!
                              .copyWith(fontWeight: FontWeight.bold),
                        ),
                      ),
                      const SizedBox(height: 3),
                      Padding(
                        padding: const EdgeInsets.only(left: 6),
                        child: Text(
                            notification?.date != null
                                ? dateSlashFormatter.format(notification!.date!)
                                : '',
                            style:
                                Theme.of(context).textTheme.bodySmallTeritary),
                      ),
                      Html(
                        data: notification?.message ?? "",
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Divider(
            indent: universalPadding,
            endIndent: universalPadding,
          ),
        ],
      ),
    );
  }
}
