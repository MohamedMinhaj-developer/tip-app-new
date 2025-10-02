import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';
import 'package:tipapp/state/profile/profile_bloc.dart';
import 'package:tipapp/utils/utils.dart';

class ProfileImageDelete extends StatelessWidget {
  const ProfileImageDelete({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileBloc, ProfileState>(
      buildWhen: (previous, current) =>
          previous.profileImage != current.profileImage ||
          previous.editMode != current.editMode,
      builder: (context, state) {
        return ImageInput(
          showDelete: false,
          image: state.profileImage,
          imageUrl:
              context.read<AuthBloc>().state.currentUser?.profilePictureURL ??
                  "",
          // onImageSelected: (image) =>
          //     context.read<ProfileBloc>().add(SetProfileImage(image)),
          // onImageRemoved: () =>
          //     context.read<ProfileBloc>().add(RemoveProfileImage()),
          // readOnly: !state.editMode,

          placeholder: Image.asset(
            'assets/images/profile.png',
            fit: BoxFit.contain,
          ),
          size: screenHeight * 0.15,
          circular: true,
        );
      },
    );
  }
}
