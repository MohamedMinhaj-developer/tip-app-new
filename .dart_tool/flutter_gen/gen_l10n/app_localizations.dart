import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen_l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en')
  ];

  /// No description provided for @title.
  ///
  /// In en, this message translates to:
  /// **'Tip App 2'**
  String get title;

  /// No description provided for @theTippingApp.
  ///
  /// In en, this message translates to:
  /// **'The Tipping App'**
  String get theTippingApp;

  /// No description provided for @searchByCountryNameOrDialCode.
  ///
  /// In en, this message translates to:
  /// **'Search by country name or dial code'**
  String get searchByCountryNameOrDialCode;

  /// No description provided for @justPatchingThingsUp.
  ///
  /// In en, this message translates to:
  /// **'Just patching things up. This\'ll be over in a jiffy.'**
  String get justPatchingThingsUp;

  /// No description provided for @or.
  ///
  /// In en, this message translates to:
  /// **'Or'**
  String get or;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @notSpecifiedYet.
  ///
  /// In en, this message translates to:
  /// **'Not Specified Yet'**
  String get notSpecifiedYet;

  /// No description provided for @pleaseSelect.
  ///
  /// In en, this message translates to:
  /// **'Please Select'**
  String get pleaseSelect;

  /// No description provided for @serviceProvider.
  ///
  /// In en, this message translates to:
  /// **'Service Provider'**
  String get serviceProvider;

  /// No description provided for @tipper.
  ///
  /// In en, this message translates to:
  /// **'Tipper'**
  String get tipper;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get signOut;

  /// No description provided for @noDataAvailable.
  ///
  /// In en, this message translates to:
  /// **'No data available'**
  String get noDataAvailable;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @typeHere.
  ///
  /// In en, this message translates to:
  /// **'Type here...'**
  String get typeHere;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @seeMore.
  ///
  /// In en, this message translates to:
  /// **'See more'**
  String get seeMore;

  /// No description provided for @seeLess.
  ///
  /// In en, this message translates to:
  /// **'See less'**
  String get seeLess;

  /// No description provided for @tipApp.
  ///
  /// In en, this message translates to:
  /// **'Tip App'**
  String get tipApp;

  /// No description provided for @typeYourEmail.
  ///
  /// In en, this message translates to:
  /// **'Type your email'**
  String get typeYourEmail;

  /// No description provided for @typeYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Type your password'**
  String get typeYourPassword;

  /// No description provided for @enterYourEmailAddress.
  ///
  /// In en, this message translates to:
  /// **'Enter your email address'**
  String get enterYourEmailAddress;

  /// No description provided for @pleaseEnterYourEmailAddress.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email address'**
  String get pleaseEnterYourEmailAddress;

  /// No description provided for @pleaseEnterYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Please enter your password'**
  String get pleaseEnterYourPassword;

  /// No description provided for @pleaseEnterAValidEmailAddress.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email address'**
  String get pleaseEnterAValidEmailAddress;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcome;

  /// No description provided for @tipForTheServiceYouReceivedAnd.
  ///
  /// In en, this message translates to:
  /// **'Tip for the service you have received and\n'**
  String get tipForTheServiceYouReceivedAnd;

  /// No description provided for @orLeaveFeedback.
  ///
  /// In en, this message translates to:
  /// **'or leave Feedback'**
  String get orLeaveFeedback;

  /// No description provided for @forgotPasswordQ.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get forgotPasswordQ;

  /// No description provided for @signInWithApple.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Apple'**
  String get signInWithApple;

  /// No description provided for @signInWithFB.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Facebook'**
  String get signInWithFB;

  /// No description provided for @signInWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Sign in with Google'**
  String get signInWithGoogle;

  /// No description provided for @dontHaveAnAccountYet.
  ///
  /// In en, this message translates to:
  /// **'Don’t have any account yet?'**
  String get dontHaveAnAccountYet;

  /// No description provided for @signUpHere.
  ///
  /// In en, this message translates to:
  /// **'Sign Up Here'**
  String get signUpHere;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signIn;

  /// No description provided for @registration.
  ///
  /// In en, this message translates to:
  /// **'Registration'**
  String get registration;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccount;

  /// No description provided for @confirmYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm your password'**
  String get confirmYourPassword;

  /// No description provided for @signUpWithApple.
  ///
  /// In en, this message translates to:
  /// **'Sign up with Apple'**
  String get signUpWithApple;

  /// No description provided for @signUpWithFB.
  ///
  /// In en, this message translates to:
  /// **'Sign up with Facebook'**
  String get signUpWithFB;

  /// No description provided for @signUpWithGoogle.
  ///
  /// In en, this message translates to:
  /// **'Sign up with Google'**
  String get signUpWithGoogle;

  /// No description provided for @alreadyHaveAnAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get alreadyHaveAnAccount;

  /// No description provided for @signInHere.
  ///
  /// In en, this message translates to:
  /// **'Sign In Here'**
  String get signInHere;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signUp;

  /// No description provided for @passwordMustContainAtLeastOneUppercaseLetterOneLowercaseLetterOneNumberAndBeAtLeast8CharactersLong.
  ///
  /// In en, this message translates to:
  /// **'At lease one uppercase letter, At lease one lowercase letter, At lease one number , at lease 8 characters long'**
  String get passwordMustContainAtLeastOneUppercaseLetterOneLowercaseLetterOneNumberAndBeAtLeast8CharactersLong;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsDoNotMatch;

  /// No description provided for @pleaseCompleteYourRegistration.
  ///
  /// In en, this message translates to:
  /// **'Please complete your registration'**
  String get pleaseCompleteYourRegistration;

  /// No description provided for @pleaseConfirmYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your password'**
  String get pleaseConfirmYourPassword;

  /// No description provided for @pleaseEnterYourBankName.
  ///
  /// In en, this message translates to:
  /// **'Please enter your bank name'**
  String get pleaseEnterYourBankName;

  /// No description provided for @pleaseEnterAValidAccountNumber.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid account number (8-20 digits)'**
  String get pleaseEnterAValidAccountNumber;

  /// No description provided for @pleaseEnterAValidIbanNumber.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid IBAN number'**
  String get pleaseEnterAValidIbanNumber;

  /// No description provided for @pleaseEnterYourFirstName.
  ///
  /// In en, this message translates to:
  /// **'Please enter your first name'**
  String get pleaseEnterYourFirstName;

  /// No description provided for @pleaseEnterYourLastName.
  ///
  /// In en, this message translates to:
  /// **'Please enter your last name'**
  String get pleaseEnterYourLastName;

  /// No description provided for @pleaseEnterYourAddress.
  ///
  /// In en, this message translates to:
  /// **'Please enter your address'**
  String get pleaseEnterYourAddress;

  /// No description provided for @pleaseEnterYourBirthday.
  ///
  /// In en, this message translates to:
  /// **'Please enter your birthday'**
  String get pleaseEnterYourBirthday;

  /// No description provided for @pleaseEnterYourPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Please enter your phone number'**
  String get pleaseEnterYourPhoneNumber;

  /// No description provided for @pleaseEnterYourCountry.
  ///
  /// In en, this message translates to:
  /// **'Please enter your country'**
  String get pleaseEnterYourCountry;

  /// No description provided for @pleaseEnterYourCity.
  ///
  /// In en, this message translates to:
  /// **'Please enter your city'**
  String get pleaseEnterYourCity;

  /// No description provided for @youAlreadyHaveAnAccount.
  ///
  /// In en, this message translates to:
  /// **'You already have an account'**
  String get youAlreadyHaveAnAccount;

  /// No description provided for @uploadPicture.
  ///
  /// In en, this message translates to:
  /// **'Upload Picture'**
  String get uploadPicture;

  /// No description provided for @pleaseSelectAnImageWithAspectRatio.
  ///
  /// In en, this message translates to:
  /// **'Please select an image with a 1:1, 3:4, or 4:3 aspect ratio'**
  String get pleaseSelectAnImageWithAspectRatio;

  /// No description provided for @firstName.
  ///
  /// In en, this message translates to:
  /// **'First Name'**
  String get firstName;

  /// No description provided for @lastName.
  ///
  /// In en, this message translates to:
  /// **'Last Name'**
  String get lastName;

  /// No description provided for @address.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get address;

  /// No description provided for @dob.
  ///
  /// In en, this message translates to:
  /// **'Date of Birth'**
  String get dob;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// No description provided for @whatsapp.
  ///
  /// In en, this message translates to:
  /// **'Whatsapp'**
  String get whatsapp;

  /// No description provided for @useSameNumber.
  ///
  /// In en, this message translates to:
  /// **'Use same number'**
  String get useSameNumber;

  /// No description provided for @country.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get country;

  /// No description provided for @city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get city;

  /// No description provided for @bio.
  ///
  /// In en, this message translates to:
  /// **'Bio'**
  String get bio;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editProfile;

  /// No description provided for @bankDetails.
  ///
  /// In en, this message translates to:
  /// **'Bank Details'**
  String get bankDetails;

  /// No description provided for @bankName.
  ///
  /// In en, this message translates to:
  /// **'Bank Name'**
  String get bankName;

  /// No description provided for @accountNumber.
  ///
  /// In en, this message translates to:
  /// **'Account Number'**
  String get accountNumber;

  /// No description provided for @ibanNumber.
  ///
  /// In en, this message translates to:
  /// **'IBAN Number'**
  String get ibanNumber;

  /// No description provided for @registeredSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Registered Successfully'**
  String get registeredSuccessfully;

  /// No description provided for @passwordMustContainAtLeastOneUppercaseLetter.
  ///
  /// In en, this message translates to:
  /// **'AtLeast One Uppercase Letter'**
  String get passwordMustContainAtLeastOneUppercaseLetter;

  /// No description provided for @passwordMustContainAtLeastOneLowercaseLetter.
  ///
  /// In en, this message translates to:
  /// **'AtLeast One Lowercase Letter'**
  String get passwordMustContainAtLeastOneLowercaseLetter;

  /// No description provided for @passwordMustContainAtLeastOneNumber.
  ///
  /// In en, this message translates to:
  /// **'AtLeast One Number'**
  String get passwordMustContainAtLeastOneNumber;

  /// No description provided for @passwordMustBeAtLeast8CharactersLong.
  ///
  /// In en, this message translates to:
  /// **'AtLeast 8 Characters Long'**
  String get passwordMustBeAtLeast8CharactersLong;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password'**
  String get forgotPassword;

  /// No description provided for @pleaseEnterYourEmailToReceiveOTP.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email address to receive an OTP code'**
  String get pleaseEnterYourEmailToReceiveOTP;

  /// No description provided for @otpSentToEmail.
  ///
  /// In en, this message translates to:
  /// **'OTP sent to email'**
  String get otpSentToEmail;

  /// No description provided for @weJustSentASixDigitOTP.
  ///
  /// In en, this message translates to:
  /// **'We just sent a 6 digit OTP to your email\n Enter code here to proceed'**
  String get weJustSentASixDigitOTP;

  /// No description provided for @pleaseEnterTheOTPYouReceivedToProceed.
  ///
  /// In en, this message translates to:
  /// **'Please enter the otp you received to proceed'**
  String get pleaseEnterTheOTPYouReceivedToProceed;

  /// No description provided for @didntGetAnOTP.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t get an OTP?'**
  String get didntGetAnOTP;

  /// No description provided for @resendOTP.
  ///
  /// In en, this message translates to:
  /// **'Resend OTP'**
  String get resendOTP;

  /// No description provided for @otpResent.
  ///
  /// In en, this message translates to:
  /// **'OTP Resent'**
  String get otpResent;

  /// No description provided for @resetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get resetPassword;

  /// No description provided for @passwordResetSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Password reset successfully'**
  String get passwordResetSuccessfully;

  /// No description provided for @pleaseTipForTheServiceYouHaveReceivedRateMyServiceAndLeaveYourFeedback.
  ///
  /// In en, this message translates to:
  /// **'Please tip for the service you have received, rate my service and leave your feedback'**
  String get pleaseTipForTheServiceYouHaveReceivedRateMyServiceAndLeaveYourFeedback;

  /// No description provided for @itHasBeenAPleasureToServeYou.
  ///
  /// In en, this message translates to:
  /// **'It has been a pleasure to serve you'**
  String get itHasBeenAPleasureToServeYou;

  /// No description provided for @iamThe.
  ///
  /// In en, this message translates to:
  /// **'I am the'**
  String get iamThe;

  /// No description provided for @switchAccounts.
  ///
  /// In en, this message translates to:
  /// **'Switch Accounts'**
  String get switchAccounts;

  /// No description provided for @signInAsATipper.
  ///
  /// In en, this message translates to:
  /// **'Sign in as a Tipper'**
  String get signInAsATipper;

  /// No description provided for @signInAsAServiceProvider.
  ///
  /// In en, this message translates to:
  /// **'Sign in as a Service Provider'**
  String get signInAsAServiceProvider;

  /// No description provided for @doYouReallyWantToSignInAsA.
  ///
  /// In en, this message translates to:
  /// **'Do you want to sign in as a {role}'**
  String doYouReallyWantToSignInAsA(Object role);

  /// No description provided for @doYouReallyWantToSwitchTo.
  ///
  /// In en, this message translates to:
  /// **'Do you want to switch to {role}'**
  String doYouReallyWantToSwitchTo(Object role);

  /// No description provided for @doYouReallyWantToSignOut.
  ///
  /// In en, this message translates to:
  /// **'Do you really want to sign out?'**
  String get doYouReallyWantToSignOut;

  /// No description provided for @successfullyRegisteredAsA.
  ///
  /// In en, this message translates to:
  /// **'Successfully registered as a {role}'**
  String successfullyRegisteredAsA(Object role);

  /// No description provided for @scanQRCode.
  ///
  /// In en, this message translates to:
  /// **'Scan QR Code'**
  String get scanQRCode;

  /// No description provided for @showQRCode.
  ///
  /// In en, this message translates to:
  /// **'Show QR Code'**
  String get showQRCode;

  /// No description provided for @downloadQRCode.
  ///
  /// In en, this message translates to:
  /// **'Download QR Code'**
  String get downloadQRCode;

  /// No description provided for @aboutUs.
  ///
  /// In en, this message translates to:
  /// **'About Us'**
  String get aboutUs;

  /// No description provided for @howItWorks.
  ///
  /// In en, this message translates to:
  /// **'How it Works'**
  String get howItWorks;

  /// No description provided for @tipHistory.
  ///
  /// In en, this message translates to:
  /// **'Tip History'**
  String get tipHistory;

  /// No description provided for @tipBalance.
  ///
  /// In en, this message translates to:
  /// **'Tip Balance'**
  String get tipBalance;

  /// No description provided for @myProfile.
  ///
  /// In en, this message translates to:
  /// **'My Profile'**
  String get myProfile;

  /// No description provided for @reviews.
  ///
  /// In en, this message translates to:
  /// **'Reviews'**
  String get reviews;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @ourOrigins.
  ///
  /// In en, this message translates to:
  /// **'Our origins'**
  String get ourOrigins;

  /// No description provided for @ourOriginsContent1.
  ///
  /// In en, this message translates to:
  /// **'A British project, TIP TAP THE TIPPING APP has been developed for the service providers. We have faced many challenges during COVID-19, with the world moving towards a cashless society. Therefore, we have developed this website and Applications [App] for you to be digitally [Tipped] and rewarded.\n'**
  String get ourOriginsContent1;

  /// No description provided for @ourOriginsContent2.
  ///
  /// In en, this message translates to:
  /// **'TIP TAP THE TIPPING APP\'s technical team includes highly qualified customer service executives, engineers, and developers who have wide expertise in finance, customer services, computer science, programming, and diagnostics.'**
  String get ourOriginsContent2;

  /// No description provided for @ourMissionAndVision.
  ///
  /// In en, this message translates to:
  /// **'Our mission and vision'**
  String get ourMissionAndVision;

  /// No description provided for @ourMissionAndVisionContent.
  ///
  /// In en, this message translates to:
  /// **'Our mission and vision are to move with the times and increase the efficiency of the way you are rewarded [Tipped] for your hard work and look towards the future. To accomplish your requirements, we have developed this Website and App.\n\n'**
  String get ourMissionAndVisionContent;

  /// No description provided for @onTheHomePageScanQRToGetSPDetails.
  ///
  /// In en, this message translates to:
  /// **'On the home page, scan the QR code to get the service provider details'**
  String get onTheHomePageScanQRToGetSPDetails;

  /// No description provided for @viewSPDetails.
  ///
  /// In en, this message translates to:
  /// **'View Service Provider Details'**
  String get viewSPDetails;

  /// No description provided for @youWillGetServiceProviderDetails.
  ///
  /// In en, this message translates to:
  /// **'You will get the service provider details after scanning the QR code'**
  String get youWillGetServiceProviderDetails;

  /// No description provided for @clickTipAndReview.
  ///
  /// In en, this message translates to:
  /// **'Click Tip & Service Review'**
  String get clickTipAndReview;

  /// No description provided for @underSPDetailsClickTipAndReview.
  ///
  /// In en, this message translates to:
  /// **'Under the service provider details, click the \"Tip & Service Review\" button'**
  String get underSPDetailsClickTipAndReview;

  /// No description provided for @addTipRatingAndComment.
  ///
  /// In en, this message translates to:
  /// **'Add Tip, Rating, and Comment'**
  String get addTipRatingAndComment;

  /// No description provided for @enterTheAmountYouWantToTip.
  ///
  /// In en, this message translates to:
  /// **'Enter the amount you want to tip, the rating you wish to give, and a description or comment'**
  String get enterTheAmountYouWantToTip;

  /// No description provided for @submitYourTipAndReview.
  ///
  /// In en, this message translates to:
  /// **'Submit Your Tip & Review'**
  String get submitYourTipAndReview;

  /// No description provided for @clickSubmitToConfirmTipAndReview.
  ///
  /// In en, this message translates to:
  /// **'Click the \"Submit\" button to confirm your tip and review'**
  String get clickSubmitToConfirmTipAndReview;

  /// No description provided for @choosePaymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Choose Payment Method'**
  String get choosePaymentMethod;

  /// No description provided for @ifYouHaveASavedCardYouCanProceedWithIt.
  ///
  /// In en, this message translates to:
  /// **'If you have a saved card, you can proceed with it. If you want to use a new card, click the \"Add Card\" button. Otherwise, skip the next step'**
  String get ifYouHaveASavedCardYouCanProceedWithIt;

  /// No description provided for @addCardDetails.
  ///
  /// In en, this message translates to:
  /// **'Add Card Details'**
  String get addCardDetails;

  /// No description provided for @enterCardDetailsBothVisaAndMasterCardAreAllowed.
  ///
  /// In en, this message translates to:
  /// **'Enter your card details. Both Visa and MasterCard are allowed'**
  String get enterCardDetailsBothVisaAndMasterCardAreAllowed;

  /// No description provided for @proceedWithPayment.
  ///
  /// In en, this message translates to:
  /// **'Proceed with Payment'**
  String get proceedWithPayment;

  /// No description provided for @clickProceedToCompletePayment.
  ///
  /// In en, this message translates to:
  /// **'Click the \"Proceed\" button to complete the payment'**
  String get clickProceedToCompletePayment;

  /// No description provided for @clickTipBalanceIcon.
  ///
  /// In en, this message translates to:
  /// **'Click Tip Balance Icon'**
  String get clickTipBalanceIcon;

  /// No description provided for @onHomePageClickTipBalance.
  ///
  /// In en, this message translates to:
  /// **'On the home page, click on the \"Tip Balance\" icon to view your balance'**
  String get onHomePageClickTipBalance;

  /// No description provided for @viewTipBalance.
  ///
  /// In en, this message translates to:
  /// **'View Tip Balance'**
  String get viewTipBalance;

  /// No description provided for @youCanSeeYourTotalTipBalanceAndAvailableAmount.
  ///
  /// In en, this message translates to:
  /// **'You can see your total tip balance and available amount to withdraw'**
  String get youCanSeeYourTotalTipBalanceAndAvailableAmount;

  /// No description provided for @clickTheWithdrawOption.
  ///
  /// In en, this message translates to:
  /// **'Click the Withdraw Option'**
  String get clickTheWithdrawOption;

  /// No description provided for @clickOnWithdrawToProceed.
  ///
  /// In en, this message translates to:
  /// **'Click on the \"Withdraw\" button to proceed.'**
  String get clickOnWithdrawToProceed;

  /// No description provided for @enterWithdrawAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter Withdraw Amount'**
  String get enterWithdrawAmount;

  /// No description provided for @enterAmountYouWantToWithdrawAndClickWithdraw.
  ///
  /// In en, this message translates to:
  /// **'Enter the amount you want to withdraw, then click the \"Withdraw\" button to complete the process'**
  String get enterAmountYouWantToWithdrawAndClickWithdraw;

  /// No description provided for @withdraw.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get withdraw;

  /// No description provided for @myWithdraws.
  ///
  /// In en, this message translates to:
  /// **'My Withdraws'**
  String get myWithdraws;

  /// No description provided for @thisFeatureIsCurrentlyInDevelopment.
  ///
  /// In en, this message translates to:
  /// **'This feature is currently in development'**
  String get thisFeatureIsCurrentlyInDevelopment;

  /// No description provided for @amount.
  ///
  /// In en, this message translates to:
  /// **'Tip Amount'**
  String get amount;

  /// No description provided for @aed.
  ///
  /// In en, this message translates to:
  /// **'AED'**
  String get aed;

  /// No description provided for @totalTipsSent.
  ///
  /// In en, this message translates to:
  /// **'Total Tips Sent'**
  String get totalTipsSent;

  /// No description provided for @tipReceived.
  ///
  /// In en, this message translates to:
  /// **'Tip Received'**
  String get tipReceived;

  /// No description provided for @customerRatings.
  ///
  /// In en, this message translates to:
  /// **'{ratingCount} customer ratings'**
  String customerRatings(Object ratingCount);

  /// No description provided for @stars.
  ///
  /// In en, this message translates to:
  /// **'{starCount} stars'**
  String stars(Object starCount);

  /// No description provided for @feedback.
  ///
  /// In en, this message translates to:
  /// **'Feedback'**
  String get feedback;

  /// No description provided for @outOfNumber.
  ///
  /// In en, this message translates to:
  /// **'{rating} out of {maxRating}'**
  String outOfNumber(Object maxRating, Object rating);

  /// No description provided for @attachment.
  ///
  /// In en, this message translates to:
  /// **'Attachment'**
  String get attachment;

  /// No description provided for @upload.
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get upload;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @takeapicture.
  ///
  /// In en, this message translates to:
  /// **'Take a picture'**
  String get takeapicture;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @profileUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Profile updated successfully'**
  String get profileUpdatedSuccessfully;

  /// No description provided for @accountDeletionFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete account. Please try again.'**
  String get accountDeletionFailed;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get deleteAccount;

  /// No description provided for @accountDeletedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Account deleted successfully.'**
  String get accountDeletedSuccessfully;

  /// No description provided for @youReceivedANewNotification.
  ///
  /// In en, this message translates to:
  /// **'You received a new notification'**
  String get youReceivedANewNotification;

  /// No description provided for @youShouldBeAServiceProvider.
  ///
  /// In en, this message translates to:
  /// **'You should be a service provider'**
  String get youShouldBeAServiceProvider;

  /// No description provided for @youShouldSwitchAsASPToOpenThisNotification.
  ///
  /// In en, this message translates to:
  /// **'You should switch as a service provider to open this notification'**
  String get youShouldSwitchAsASPToOpenThisNotification;

  /// No description provided for @youShouldBeATipper.
  ///
  /// In en, this message translates to:
  /// **'You should be a tipper'**
  String get youShouldBeATipper;

  /// No description provided for @youShouldSwitchAsATPToOpenThisNotification.
  ///
  /// In en, this message translates to:
  /// **'You should switch as a tipper to open this notification'**
  String get youShouldSwitchAsATPToOpenThisNotification;

  /// No description provided for @qrCode.
  ///
  /// In en, this message translates to:
  /// **'QR Code'**
  String get qrCode;

  /// No description provided for @foundOnYourParcel.
  ///
  /// In en, this message translates to:
  /// **'Found on your parcel'**
  String get foundOnYourParcel;

  /// No description provided for @qrDownloadedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'QR downloaded successfully'**
  String get qrDownloadedSuccessfully;

  /// No description provided for @errorDownloadingQR.
  ///
  /// In en, this message translates to:
  /// **'Error downloading QR'**
  String get errorDownloadingQR;

  /// No description provided for @tipappQRCode.
  ///
  /// In en, this message translates to:
  /// **'Tip App QR'**
  String get tipappQRCode;

  /// No description provided for @backToHome.
  ///
  /// In en, this message translates to:
  /// **'Back to Home'**
  String get backToHome;

  /// No description provided for @scanThisQrCode.
  ///
  /// In en, this message translates to:
  /// **'Scan this QR code'**
  String get scanThisQrCode;

  /// No description provided for @tipAndServiceReview.
  ///
  /// In en, this message translates to:
  /// **'Tip & Service Review'**
  String get tipAndServiceReview;

  /// No description provided for @aboutMe.
  ///
  /// In en, this message translates to:
  /// **'About Me'**
  String get aboutMe;

  /// No description provided for @age.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get age;

  /// No description provided for @tipAppID.
  ///
  /// In en, this message translates to:
  /// **'Tip App ID'**
  String get tipAppID;

  /// No description provided for @backToQRScanPage.
  ///
  /// In en, this message translates to:
  /// **'Back to QR Scan Page'**
  String get backToQRScanPage;

  /// No description provided for @rateMyService.
  ///
  /// In en, this message translates to:
  /// **'Rate my service'**
  String get rateMyService;

  /// No description provided for @whatElseCanIDoToImproveMyService.
  ///
  /// In en, this message translates to:
  /// **'What else can I do to improve my service?'**
  String get whatElseCanIDoToImproveMyService;

  /// No description provided for @reviewStarSelectionIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Review star selection is required'**
  String get reviewStarSelectionIsRequired;

  /// No description provided for @tipSent.
  ///
  /// In en, this message translates to:
  /// **'Tip sent'**
  String get tipSent;

  /// No description provided for @reviewSent.
  ///
  /// In en, this message translates to:
  /// **'Review sent'**
  String get reviewSent;

  /// No description provided for @thankYou.
  ///
  /// In en, this message translates to:
  /// **'Thank You!'**
  String get thankYou;

  /// No description provided for @thankYouForUsingTippingApp.
  ///
  /// In en, this message translates to:
  /// **'Thank you for using the tipping app!'**
  String get thankYouForUsingTippingApp;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @feedbackSent.
  ///
  /// In en, this message translates to:
  /// **'Feedback sent Successfully'**
  String get feedbackSent;

  /// No description provided for @yourReviews.
  ///
  /// In en, this message translates to:
  /// **'Your Reviews'**
  String get yourReviews;

  /// No description provided for @hideReply.
  ///
  /// In en, this message translates to:
  /// **'Hide Reply'**
  String get hideReply;

  /// No description provided for @viewReply.
  ///
  /// In en, this message translates to:
  /// **'View Reply'**
  String get viewReply;

  /// No description provided for @typeYourReplyHere.
  ///
  /// In en, this message translates to:
  /// **'Type your reply here'**
  String get typeYourReplyHere;

  /// No description provided for @sentReply.
  ///
  /// In en, this message translates to:
  /// **'Sent Reply'**
  String get sentReply;

  /// No description provided for @hide.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get hide;

  /// No description provided for @reply.
  ///
  /// In en, this message translates to:
  /// **'Reply'**
  String get reply;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
