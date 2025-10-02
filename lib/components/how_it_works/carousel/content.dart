import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:tipapp/services/user/user.service.dart';

Map<UserRole, List<Map<String, String>>> carouselContent(
        BuildContext context) =>
    {
      UserRole.TIPPER: [
        {
          "title": AppLocalizations.of(context)!.scanQRCode,
          "description":
              AppLocalizations.of(context)!.onTheHomePageScanQRToGetSPDetails,
          "icon": "assets/images/svg/qr-code1.svg"
        },
        {
          "title": AppLocalizations.of(context)!.viewSPDetails,
          "description":
              AppLocalizations.of(context)!.youWillGetServiceProviderDetails,
        },
        {
          "title": AppLocalizations.of(context)!.clickTipAndReview,
          "description":
              AppLocalizations.of(context)!.underSPDetailsClickTipAndReview,
          "icon": "assets/images/svg/tips-reviews-button1.svg"
        },
        {
          "title": AppLocalizations.of(context)!.addTipRatingAndComment,
          "description":
              AppLocalizations.of(context)!.enterTheAmountYouWantToTip,
        },
        {
          "title": AppLocalizations.of(context)!.submitYourTipAndReview,
          "description":
              AppLocalizations.of(context)!.clickSubmitToConfirmTipAndReview,
          "icon": "assets/images/svg/submit-button1.svg"
        },
        {
          "title": AppLocalizations.of(context)!.choosePaymentMethod,
          "description": AppLocalizations.of(context)!
              .ifYouHaveASavedCardYouCanProceedWithIt,
          "icon": "assets/images/svg/payment-method.svg"
        },
        {
          "title": AppLocalizations.of(context)!.addCardDetails,
          "description": AppLocalizations.of(context)!
              .enterCardDetailsBothVisaAndMasterCardAreAllowed,
        },
        {
          "title": AppLocalizations.of(context)!.proceedWithPayment,
          "description":
              AppLocalizations.of(context)!.clickProceedToCompletePayment,
          "icon": "assets/images/svg/proceed-button1.svg"
        },
      ],
      UserRole.SERVICE_PROVIDER: [
        {
          "title": AppLocalizations.of(context)!.clickTipBalanceIcon,
          "description":
              AppLocalizations.of(context)!.onHomePageClickTipBalance,
          "icon": "assets/images/svg/tip-balance-black.svg"
        },
        {
          "title": AppLocalizations.of(context)!.viewTipBalance,
          "description": AppLocalizations.of(context)!
              .youCanSeeYourTotalTipBalanceAndAvailableAmount,
        },
        {
          "title": AppLocalizations.of(context)!.clickTheWithdrawOption,
          "description": AppLocalizations.of(context)!.clickOnWithdrawToProceed,
          "icon": "assets/images/svg/withdraw-option.svg"
        },
        {
          "title": AppLocalizations.of(context)!.enterWithdrawAmount,
          "description": AppLocalizations.of(context)!
              .enterAmountYouWantToWithdrawAndClickWithdraw,
        },
      ],
    };
