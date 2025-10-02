import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'package:tipapp/components/tips/Tip_screen.dart';
import 'package:tipapp/screens/about_us/about_us.dart';
import 'package:tipapp/screens/auth/login/login.dart';
import 'package:tipapp/screens/auth/password_reset/password_reset_complete/password_reset_complete.dart';
import 'package:tipapp/screens/auth/password_reset/password_reset_initiate/password_reset_initiate.dart';
import 'package:tipapp/screens/auth/password_reset/password_reset_verify/password_reset_verify.dart';
import 'package:tipapp/screens/auth/role_selection/role_selection.dart';
import 'package:tipapp/screens/auth/sign_up/sign_up.dart';
import 'package:tipapp/screens/delete_account/delete_account.dart';
import 'package:tipapp/screens/feedack_sucsess/feedack_sucsess.dart';
import 'package:tipapp/screens/give_reviews/give_review.dart';
import 'package:tipapp/screens/home/home.dart';
import 'package:tipapp/screens/how_it_works/how_it_works.dart';
import 'package:tipapp/screens/notifications/notifications.dart';
import 'package:tipapp/screens/payment/payment.dart';
import 'package:tipapp/screens/profile/profile.dart';
import 'package:tipapp/screens/qr/qr.dart';
import 'package:tipapp/screens/qr_post_scan/qr.dart';
import 'package:tipapp/screens/reviews/reviews.dart';
import 'package:tipapp/screens/tip_balance/tip_balance.dart';
import 'package:tipapp/screens/tip_history/tip_history.dart';
import 'package:tipapp/screens/tip_success/tip_success.dart';
import 'package:tipapp/screens/tips/give_tip.dart';
import 'package:tipapp/screens/withdrawal_success/withdrawal_success.dart';

class Routes {
  static const login = '/login';
  static const signUp = '/sign-up';
  static const signUpStep2 = '/sign-up-step-2';
  static const signUpStep3 = '/sign-up-step-3';
  static const signUpConfirmation = '/sign-up-confirmation';
  static const roleSelection = '/role-selection';
  static const passwordResetInitiate = '/password-reset';
  static const passwordResetVerification = '/password-reset-verification';
  static const passwordResetCompletion = '/password-reset-complete';
  static const home = '/home';
  static const qr = '/qr';
  static const postQrScan = '/post-qr-scan';
  static const tipAndReview = '/tip-and-review';
  static const profile = '/profile';
  static const aboutUs = '/about-us';
  static const howItWorks = '/how-it-works';
  static const notifications = '/notifications';
  static const reviews = '/reviews';
  static const balance = '/tip-balance';
  static const history = '/tip-history';
  static const withdrawals = '/withdrawals';
  static const tipSuccess = "/tip-success";
  static const withdrawalSuccess = "/withdrawal-success";
  static const settings = '/settings';
  static const giveTips = '/give-tip';
  static const feedackSucsess = '/feedback-sucsess';
  static const payment = '/payment';
  static const tipScreen = '/tip_screen';
  static const deleteAccount = '/delete-account';

  static PageTransition? onGenerateRoute(route) {
    switch (route.name) {
      case login:
        return PageTransition(
            child: const Login(), type: PageTransitionType.fade);
      case signUp:
        return PageTransition(
            child: const SignUp(),
            childCurrent: const Login(),
            type: PageTransitionType.leftToRightJoined);
      case signUpStep2:
        return PageTransition(
            child: const SignUpStepTwo(), type: PageTransitionType.fade);
      case signUpStep3:
        return PageTransition(
            child: const SignUpStepThree(),
            childCurrent: const SignUpStepTwo(),
            type: PageTransitionType.rightToLeftJoined);
      case signUpConfirmation:
        return PageTransition(
            child: const SignUpConfirmation(), type: PageTransitionType.fade);
      case roleSelection:
        return PageTransition(
            child: const RoleSelection(isSignUpFlow: true),
            type: PageTransitionType.fade);
      case passwordResetInitiate:
        return PageTransition(
            child: const ForgotPasswordInitiate(),
            childCurrent: const Login(),
            type: PageTransitionType.rightToLeftJoined);
      case passwordResetVerification:
        return PageTransition(
            child: const ForgotPasswordVerification(),
            type: PageTransitionType.fade);
      case passwordResetCompletion:
        return PageTransition(
            child: const ForgotPasswordCompletion(),
            type: PageTransitionType.fade);
      case home:
        return PageTransition(
            child: const Home(), type: PageTransitionType.fade);
      case qr:
        return PageTransition(
            child: const QR(), type: PageTransitionType.bottomToTop);
      case postQrScan:
        return PageTransition(
            child: const QRPostScan(), type: PageTransitionType.rightToLeft);
      case tipAndReview:
        return PageTransition(
            child: const GiveReview(),
            childCurrent: const QRPostScan(),
            type: PageTransitionType.bottomToTopJoined);
      case giveTips:
        return PageTransition(
            child: const GiveTips(),
            childCurrent: const QRPostScan(),
            type: PageTransitionType.bottomToTopJoined);
      case feedackSucsess:
        return PageTransition(
            child: const FeedackSucsess(),
            childCurrent: const QRPostScan(),
            type: PageTransitionType.bottomToTopJoined);

      case payment:
        return PageTransition(
            child: const PaymentScreen(),
            childCurrent: const QRPostScan(),
            type: PageTransitionType.bottomToTopJoined);

      case tipScreen:
        return PageTransition(
            child: TipScreen(),
            childCurrent: const QRPostScan(),
            type: PageTransitionType.bottomToTopJoined);

      case profile:
        return PageTransition(
            child: const Profile(), type: PageTransitionType.fade);
      case deleteAccount:
        return PageTransition(
            child: const DeleteAccount(), type: PageTransitionType.fade);
      case aboutUs:
        return PageTransition(
            child: const AboutUs(), type: PageTransitionType.fade);
      case howItWorks:
        return PageTransition(
            child: const HowItWorks(), type: PageTransitionType.fade);
      case notifications:
        return PageTransition(
            child: const Notifications(), type: PageTransitionType.fade);
      case reviews:
        return PageTransition(
            child: const Reviews(), type: PageTransitionType.rightToLeft);
      case balance:
        return PageTransition(
            child: const TipBalance(), type: PageTransitionType.leftToRight);
      case history:
        return PageTransition(
            child: const TipHistory(), type: PageTransitionType.leftToRight);
      case withdrawals:
        return PageTransition(
            child: Container(), type: PageTransitionType.fade);
      case tipSuccess:
        return PageTransition(
            child: const TipSuccess(), type: PageTransitionType.fade);
      case withdrawalSuccess:
        return PageTransition(
            child: const WithdrawalSuccess(), type: PageTransitionType.fade);
      case settings:
        return PageTransition(
            child: Container(), type: PageTransitionType.fade);

      default:
        return null;
    }
  }
}
