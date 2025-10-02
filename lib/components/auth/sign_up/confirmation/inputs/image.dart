import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/state/auth/sign_up/sign_up_bloc.dart';
import 'package:tipapp/utils/utils.dart';

class ProfileImageInput extends StatelessWidget {
  const ProfileImageInput({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpBloc, SignUpState>(
      buildWhen: (previous, current) => previous.profileImage != current.profileImage || previous.editMode != current.editMode,
      builder: (context, state) {
        return ImageInput(
          image: state.profileImage,
          onImageSelected: (image) => context.read<SignUpBloc>().add(SetProfileImage(image)),
          onImageRemoved: () => context.read<SignUpBloc>().add(RemoveProfileImage()),
          readOnly: !state.editMode,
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
