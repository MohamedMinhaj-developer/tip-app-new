import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/components/common/core/core.dart';
import 'package:tipapp/components/profile/profile.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/services/user/model/user.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';
import 'package:tipapp/state/profile/profile_bloc.dart';

class Portrait extends StatefulWidget {
  const Portrait({super.key});

  @override
  State<Portrait> createState() => _PortraitState();
}

class _PortraitState extends State<Portrait> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    context.read<ProfileBloc>().add(SetFormKey(_formKey));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    bool isZoomEnabled = MediaQuery.of(context).size.width > 500;

    return SingleChildScrollView(
      scrollDirection: isZoomEnabled ? Axis.horizontal : Axis.vertical,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          const PageTitle(),
          const SizedBox(height: 5),
          Form(
            key: _formKey,
            child: Column(
              children: [
                const ProfileImageInput(),
                const SizedBox(height: 30),
                const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: FirstNameInput()),
                    SizedBox(width: universalPadding),
                    Expanded(child: LastNameInput()),
                  ],
                ),
                const SizedBox(height: 15),
                const EmailInput(),
                const SizedBox(height: 15),
                const AddressInput(),
                const SizedBox(height: 15),
                const DOBInput(),
                const SizedBox(height: 15),
                const PhoneNumberInput(),
                const SizedBox(height: 15),
                const WhatsappInput(),
                const SizedBox(height: 15),
                const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: CountryInput()),
                    SizedBox(width: universalPadding),
                    Expanded(child: CityInput()),
                  ],
                ),
                const SizedBox(height: 15),
                const BioInput(),
                if (context.read<AuthBloc>().state.currentUser!.role ==
                        UserRole.SERVICE_PROVIDER ||
                    context.read<AuthBloc>().state.currentUser!.role ==
                        UserRole.BOTH)
                  Column(
                    children: [
                      const SizedBox(height: 15),
                      TextDivider(
                          text: AppLocalizations.of(context)!.bankDetails),
                      const SizedBox(height: 15),
                      const Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(child: BankNameInput()),
                          SizedBox(width: universalPadding),
                          Expanded(child: AccountNumberInput()),
                        ],
                      ),
                      const SizedBox(height: 15),
                      const IBANInput(),
                    ],
                  ),
              ],
            ),
          ),
          const SizedBox(height: 15),
          const PrimaryAction(),
          const SizedBox(height: 15),
        ],
      ),
    );
  }
}
