import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:provider/single_child_widget.dart';
import 'package:tipapp/state/auth/auth_bloc.dart' as auth;
import 'package:tipapp/state/auth/password_reset/password_reset_bloc.dart' as password_reset;
import 'package:tipapp/state/auth/sign_up/sign_up_bloc.dart' as signup;
import 'package:tipapp/state/global/global_bloc.dart';
import 'package:tipapp/state/loader/loader_bloc.dart';
import 'package:tipapp/state/profile/profile_bloc.dart' as profile;
import 'package:tipapp/state/notification/notification_bloc.dart' as notification;
import 'package:tipapp/state/tip/tip_bloc.dart' as tip;
import 'package:tipapp/state/settings/setting_bloc.dart';

import 'auth/auth_bloc.dart';

List<SingleChildWidget> rootBlocProviders = [
  BlocProvider(create: (context) {
    final bloc = GlobalBloc();
    PackageInfo.fromPlatform().then((PackageInfo packageInfo) => bloc.add(SetVersion(packageInfo.version)));
    return bloc;
  }),
  BlocProvider(create: (context) => SettingBloc()..add(LoadSettings())),
  BlocProvider(create: (context) => auth.AuthBloc()..add(auth.RefreshUser(context))),
  BlocProvider(create: (context) => notification.NotificationBloc()),
  BlocProvider(create: (context) => signup.SignUpBloc()),
  BlocProvider(create: (context) => password_reset.PasswordResetBloc()),
  BlocProvider(create: (context) => LoaderBloc()),
  BlocProvider(create: (context) => profile.ProfileBloc()),
  BlocProvider(create: (context) => tip.TipBloc()),
];

void resetStates(BuildContext context) {
  context.read<auth.AuthBloc>().add(auth.Reset());
  context.read<profile.ProfileBloc>().add(profile.Reset());
  context.read<signup.SignUpBloc>().add(signup.Reset());
  context.read<password_reset.PasswordResetBloc>().add(password_reset.Reset());
  context.read<notification.NotificationBloc>().add(notification.Reset());
  context.read<tip.TipBloc>().add(tip.Reset());
}
