import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tipapp/components/common/common.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';
import 'package:tipapp/state/auth/sign_up/sign_up_bloc.dart';

class ProfileImageInput extends StatelessWidget {
  const ProfileImageInput({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpBloc, SignUpState>(
      buildWhen: (previous, current) => previous.profileImage != current.profileImage,
      builder: (context, state) {
        return BlocBuilder<AuthBloc, AuthState>(
          buildWhen: (previous, current) => previous.currentUser?.profilePictureURL != current.currentUser?.profilePictureURL,
          builder: (context, state) {
            return ImageInput(
              imageUrl: state.currentUser?.profilePictureURL,
              onImageSelected: (image) => context.read<SignUpBloc>().add(SetProfileImage(image)),
              onImageRemoved: () => context.read<SignUpBloc>().add(RemoveProfileImage()),
            );
          },
        );
      },
    );
  }
}
