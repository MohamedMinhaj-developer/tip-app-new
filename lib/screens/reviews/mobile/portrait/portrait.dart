import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tipapp/services/user/user.service.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';

import 'service_provider.dart';
import 'tipper.dart';

class Portrait extends StatelessWidget {
  const Portrait({super.key});

  @override
  Widget build(BuildContext context) {
    if (context.read<AuthBloc>().state.activeRole ==
        UserRole.SERVICE_PROVIDER) {
      return const ServiceProvider();
    }
    return const Tipper();
  }
}
