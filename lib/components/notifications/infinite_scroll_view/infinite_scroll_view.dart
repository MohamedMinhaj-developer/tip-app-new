import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tipapp/components/common/common.dart';
import 'package:tipapp/services/notification/notification.service.dart';
import 'package:tipapp/state/notification/notification_bloc.dart';

import 'list_item.dart';

class InfiniteScrollView extends StatefulWidget {
  const InfiniteScrollView({super.key});

  @override
  State<InfiniteScrollView> createState() => _InfiniteScrollViewState();
}

class _InfiniteScrollViewState extends State<InfiniteScrollView> {
  @override
  void initState() {
    context.read<NotificationBloc>().add(MarkAllAsRead());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final notificationBloc = context.read<NotificationBloc>();
    return PagedListView<int, NotificationItem>(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      pagingController: notificationBloc.state.pagingController,
      builderDelegate: PagedChildBuilderDelegate<NotificationItem>(
        itemBuilder: (context, item, index) => NotificationWidget(
          notification: item,
          onTap: (notification) =>
              notificationBloc.add(OnNotificationTap(context, notification)),
        ),
        noItemsFoundIndicatorBuilder: (context) => const NoDataWidget(),
      ),
    );
  }
}
