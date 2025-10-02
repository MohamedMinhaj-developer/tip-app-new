import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:tipapp/components/reviews/primary_action.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/services/user/user.service.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';
import 'package:tipapp/state/rating/rating_bloc.dart';
import 'package:tipapp/state/tip/tip_bloc.dart';

import '../../components/common/core/new_appbar.dart';
import 'mobile/mobile.dart';

class Reviews extends StatefulWidget {
  const Reviews({super.key});

  @override
  State<Reviews> createState() => _ReviewsState();
}

class _ReviewsState extends State<Reviews> {
  @override
  void initState() {
    onRefresh();
    super.initState();
  }

  onRefresh() {
    if (context.read<AuthBloc>().state.activeRole ==
        UserRole.SERVICE_PROVIDER) {
      context
          .read<TipBloc>()
          .state
          .serviceProviderTipPagingController
          .refresh();
    } else {
      context.read<TipBloc>().state.tipperTipPagingController.refresh();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const CustomAppBarRow(
            title: 'Reviews',
            // Customize AppBar title if needed
          ),
          Expanded(
            child: BlocProvider(
              create: (context) =>
                  RatingBloc()..add(FetchRatingSummary(context)),
              child: Builder(
                builder: (context) {
                  return RefreshIndicator(
                    onRefresh: () async {
                      onRefresh();
                      context
                          .read<RatingBloc>()
                          .add(FetchRatingSummary(context));
                    },
                    child: CustomScrollView(
                      slivers: [
                        SliverList(
                          delegate: SliverChildListDelegate(
                            [
                              MediaQuery.removePadding(
                                context: context,
                                removeTop: true,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: universalPadding),
                                  child: ResponsiveSizer(builder:
                                      (context, orientation, screenType) {
                                    return const Mobile();
                                  }),
                                ),
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
          const PrimaryAction(),
        ],
      ),
    );
  }
}
