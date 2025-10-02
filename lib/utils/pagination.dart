import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tipapp/types/server_data.dart';

import '../screens/auth/role_selection/role_selection.dart';
import '../screens/home/home.dart';
import '../services/user/model/user_role.dart';

extension PagingControllerExt on PagingController {
  Future processRequest<T>(Future<PaginatedResponse<T>> Function(int, int) request, int? page, {int pageSize = 10, T Function(T)? transfomer}) async {
    page ??= firstPageKey ?? 1;
    if (page == firstPageKey && itemList != null && itemList!.isNotEmpty) {
      clear();
    }
    final response = await request(page!, pageSize);
    if (transfomer != null) {
      response.runTransformers([transfomer]);
    }
    if (response.items.length < pageSize) {
      appendLastPage(response.items);
    } else {
      final nextPageKey = page + 1;
      appendPage(response.items, nextPageKey);
    }
  }
  void clear() {
    itemList = null;
    nextPageKey = firstPageKey;
  }
}



Widget navigateRoleScreen(
  BuildContext context,
  UserRole role,
) {
  print('checkUSeRRole 1/////$role');
  if (role == UserRole.BOTH ||
      role == UserRole.NOT_REGISTERED ||
      role == UserRole.UNKNOWN) {
    return const RoleSelection(isSignUpFlow: false);
    // Navigator.pushNamed(context, Routes.roleSelection);
    // // if (event.user.role != UserRole.BOTH && !event.isSignUp) {
    // //   Toast.error(AppLocalizations.of(event.context)!
    // //       .pleaseCompleteYourRegistration);
    // }
  } else {
    // add(SetActiveRole(role));
    // Navigator.pushNamedAndRemoveUntil(
    //     context, Routes.home, (route) => false);
    return const Home();
  }
}