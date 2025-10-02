import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';
import 'package:tipapp/state/profile/profile_bloc.dart';

import '../../components/common/core/new_appbar2.dart';
import 'mobile/mobile.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      BlocProvider.of<AuthBloc>(context).add(RefreshUser(context));
      BlocProvider.of<ProfileBloc>(context)
        ..add(const ToggleEditMode(editMode: false))
        ..add(SyncCurrentUserDetails());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(130),
        child: BlocBuilder<ProfileBloc, ProfileState>(
          builder: (context, state) {
            return CustomAppBarRow2(
              showEditButton: true,
              blocType: AppBarBlocType.profile,
              isProfileScreen: true,
              editMode: state.editMode,
            );
          },
        ),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          BlocProvider.of<AuthBloc>(context).add(RefreshUser(context));
        },
        child: BlocListener<AuthBloc, AuthState>(
          listenWhen: (previous, current) =>
              previous.currentUser != current.currentUser,
          listener: (context, state) {
            BlocProvider.of<ProfileBloc>(context).add(SyncCurrentUserDetails());
          },
          child: CustomScrollView(
            slivers: [
              SliverList(
                delegate: SliverChildListDelegate(
                  [
                    Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: universalPadding),
                        child: ResponsiveSizer(
                          builder: (context, orientation, screenType) {
                            return const Mobile(); // TODO: Change to the lines below to switch between mobile and tablet layouts
                          },
                        )),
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
