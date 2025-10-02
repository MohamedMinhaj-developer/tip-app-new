import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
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
    return ListContainer(
      child: Column(
        children: [
          Text(
            AppLocalizations.of(context)!.tipHistory,
            style: Theme.of(context)
                .textTheme
                .headlineSmall!
                .copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.only(
              bottom: 150,
            ),
            child: PagedListView<int, Tip>(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              pagingController:
                  context.read<TipBloc>().state.tipperTipPagingController,
              builderDelegate: PagedChildBuilderDelegate<Tip>(
                itemBuilder: (context, item, index) => TipWidget(
                  tip: item,
                ),
                noItemsFoundIndicatorBuilder: (context) => const Padding(
                  padding: EdgeInsets.only(bottom: 15),
                  child: NoDataWidget(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
// class InfiniteScrollView extends StatefulWidget {
//   const InfiniteScrollView({super.key});

//   @override
//   State<InfiniteScrollView> createState() => _InfiniteScrollViewState();
// }

// class _InfiniteScrollViewState extends State<InfiniteScrollView> {
//   @override
//   Widget build(BuildContext context) {
//     return ListContainer(
//       child: Column(
//         children: [
//           Text(
//             AppLocalizations.of(context)!.tipReceived,
//             style: Theme.of(context)
//                 .textTheme
//                 .headlineSmall!
//                 .copyWith(fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 20),
//           PagedListView<int, Tip>(
//             shrinkWrap: true,
//             physics: const NeverScrollableScrollPhysics(),
//             pagingController:
//                 context.read<TipBloc>().state.tipperTipPagingController,
//             builderDelegate: PagedChildBuilderDelegate<Tip>(
//               itemBuilder: (context, item, index) => TipWidget(
//                 tip: item,
//               ),
//               noItemsFoundIndicatorBuilder: (context) => const Padding(
//                 padding: EdgeInsets.only(bottom: 15),
//                 child: NoDataWidget(),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
