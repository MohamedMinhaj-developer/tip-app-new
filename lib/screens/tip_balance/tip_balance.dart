import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/components/tip_balance/tip_balance.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';
import 'package:tipapp/state/tip/tip_bloc.dart';

import '../../components/common/core/new_appbar.dart';
import 'mobile/mobile.dart';

class TipBalance extends StatefulWidget {
  const TipBalance({super.key});

  @override
  State<TipBalance> createState() => _TipBalanceState();
}

class _TipBalanceState extends State<TipBalance> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context
          .read<TipBloc>()
          .state
          .serviceProviderTipPagingController
          .refresh();
    });
    context.read<AuthBloc>().add(RefreshUser(context));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: TwoToneContainer(
        child: RefreshIndicator(
          onRefresh: () async {
            context
                .read<TipBloc>()
                .state
                .serviceProviderTipPagingController
                .refresh();
            context.read<AuthBloc>().add(RefreshUser(context));
          },
          child: Column(
            children: [
              const CustomAppBarRow(
                title: 'Tip Balance',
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
                              return const Mobile(); // TODO: Switch between mobile and tablet layouts if necessary
                              // if (screenType == ScreenType.mobile) return const Mobile();
                              // return const Tablet();
                            }),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const ActionButtons(),
            ],
          ),
        ),
      ),
    );
  }
}
