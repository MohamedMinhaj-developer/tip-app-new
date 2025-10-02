import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tipapp/components/common/common.dart';
import 'package:tipapp/services/tip/tip.service.dart';
import 'package:tipapp/state/tip/tip_bloc.dart';

import 'list_item.dart';

class InfiniteScrollView extends StatefulWidget {
  const InfiniteScrollView({super.key});

  @override
  State<InfiniteScrollView> createState() => _InfiniteScrollViewState();
}

class _InfiniteScrollViewState extends State<InfiniteScrollView> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: PagedListView<int, Tip>(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        pagingController: context.read<TipBloc>().state.tipperTipPagingController,
        builderDelegate: PagedChildBuilderDelegate<Tip>(
          itemBuilder: (context, item, index) => ReviewWidget(
            tip: item,
          ),
          noItemsFoundIndicatorBuilder: (context) => const Padding(
            padding: EdgeInsets.only(bottom: 15),
            child: NoDataWidget(),
          ),
        ),
      ),
    );
  }
}
