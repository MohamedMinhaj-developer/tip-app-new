import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';
import 'package:tipapp/state/tip/tip_bloc.dart';

import '../../components/common/core/new_appbar.dart';
import 'mobile/mobile.dart';

class TipHistory extends StatefulWidget {
  const TipHistory({super.key});

  @override
  State<TipHistory> createState() => _TipHistoryState();
}

class _TipHistoryState extends State<TipHistory> {
  @override
  void initState() {
    context.read<TipBloc>().state.tipperTipPagingController.refresh();
    context.read<AuthBloc>().add(RefreshUser(context));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: TwoToneContainer(
        child: RefreshIndicator(
          onRefresh: () async {
            context.read<TipBloc>().state.tipperTipPagingController.refresh();
            context.read<AuthBloc>().add(RefreshUser(context));
          },
          child: Column(
            children: [
              const CustomAppBarRow(
                title: 'Tip History',
              ),
              Expanded(
                child: CustomScrollView(
                  slivers: [
                    SliverList(
                      delegate: SliverChildListDelegate(
                        [
                          MediaQuery.removePadding(
                            context: context,
                            removeTop: true,
                            child: ResponsiveSizer(
                                builder: (context, orientation, screenType) {
                              return const Mobile(); // TODO: Change to the lines below to switch between mobile and tablet layouts
                              // if (screenType == ScreenType.mobile) return const Mobile();
                              // return const Tablet();
                            }),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
