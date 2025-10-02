part of 'profile_bloc.dart';

class ProfileState extends Equatable {
  late final TextEditingController firstNameController;
  late final TextEditingController lastNameController;
  late final TextEditingController addressController;
  late final TextEditingController dobController;
  late final TextEditingController countryController;
  late final TextEditingController cityController;
  late final TextEditingController bioController;
  late final TextEditingController bankNameController;
  late final TextEditingController accountNumberController;
  late final TextEditingController ibanController;
  late final String phone;
  late final String whatsapp;
  final File? profileImage;
  final bool loading;
  final bool editMode;
  final GlobalKey<FormState>? formKey;
  final int? forceReload;

  ProfileState({
    TextEditingController? firstNameController,
    TextEditingController? lastNameController,
    TextEditingController? addressController,
    TextEditingController? dobController,
    TextEditingController? countryController,
    TextEditingController? cityController,
    TextEditingController? bioController,
    TextEditingController? bankNameController,
    TextEditingController? accountNumberController,
    TextEditingController? ibanController,
    String? phone,
    String? whatsapp,
    this.profileImage,
    this.loading = false,
    this.editMode = false,
    this.formKey,
    this.forceReload,
  }) {
    final currentUser = BlocProvider.of<AuthBloc>(GlobalKeys.navigatorKey.currentContext!).state.currentUser!;
    this.firstNameController = firstNameController ?? TextEditingController(text: currentUser.firstName);
    this.lastNameController = lastNameController ?? TextEditingController(text: currentUser.lastName);
    this.addressController = addressController ?? TextEditingController(text: currentUser.address);
    this.dobController = dobController ?? TextEditingController(text: currentUser.dateOfBirth);
    this.countryController = countryController ?? TextEditingController(text: currentUser.country);
    this.cityController = cityController ?? TextEditingController(text: currentUser.city);
    this.bioController = bioController ?? TextEditingController(text: currentUser.bio);
    this.bankNameController = bankNameController ?? TextEditingController(text: currentUser.bankDetails?.bankName);
    this.accountNumberController = accountNumberController ?? TextEditingController(text: currentUser.bankDetails?.accountNumber);
    this.ibanController = ibanController ?? TextEditingController(text: currentUser.bankDetails?.ibanNumber);
    this.phone = phone ?? currentUser.phone;
    this.whatsapp = whatsapp ?? currentUser.whatsapp;
  }

  ProfileState copyWith({
    TextEditingController? firstNameController,
    TextEditingController? lastNameController,
    TextEditingController? addressController,
    TextEditingController? dobController,
    TextEditingController? countryController,
    TextEditingController? cityController,
    TextEditingController? bioController,
    TextEditingController? bankNameController,
    TextEditingController? accountNumberController,
    TextEditingController? ibanController,
    String? phone,
    String? whatsapp,
    Optional<File>? profileImage,
    bool? loading,
    bool? editMode,
    GlobalKey<FormState>? formKey,
    int? forceReload,
  }) =>
      ProfileState(
        firstNameController: firstNameController ?? this.firstNameController,
        lastNameController: lastNameController ?? this.lastNameController,
        addressController: addressController ?? this.addressController,
        dobController: dobController ?? this.dobController,
        countryController: countryController ?? this.countryController,
        cityController: cityController ?? this.cityController,
        bioController: bioController ?? this.bioController,
        bankNameController: bankNameController ?? this.bankNameController,
        accountNumberController: accountNumberController ?? this.accountNumberController,
        ibanController: ibanController ?? this.ibanController,
        phone: phone ?? this.phone,
        whatsapp: whatsapp ?? this.whatsapp,
        profileImage: profileImage != null ? profileImage.orElseNull : this.profileImage,
        loading: loading ?? this.loading,
        editMode: editMode ?? this.editMode,
        formKey: formKey ?? this.formKey,
        forceReload: forceReload ?? this.forceReload,
      );

  @override
  List get props => [
        firstNameController,
        lastNameController,
        addressController,
        dobController,
        countryController,
        cityController,
        bioController,
        bankNameController,
        accountNumberController,
        ibanController,
        phone,
        whatsapp,
        profileImage,
        loading,
        editMode,
        formKey,
        forceReload,
      ];
}
