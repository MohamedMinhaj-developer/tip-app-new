


import '../services/user/model/user_role.dart';


class Mappers {

 static String userRoleToString(UserRole role) {
  switch (role) {
    case UserRole.BOTH:
      return 'both';
    case UserRole.TIPPER:
      return 'tipper';
    case UserRole.SERVICE_PROVIDER:
      return 'sp';
    case UserRole.NOT_REGISTERED:
      return 'notRegister';

    default:
      return 'unknown';
  }
}

static UserRole stringToUserRole(String role) {
  switch (role) {
    case 'both':
      return UserRole.BOTH;
    case 'tipper':
      return UserRole.TIPPER;

    case 'sp':
      return UserRole.SERVICE_PROVIDER;
    case 'notRegister':
      return UserRole.NOT_REGISTERED;

    default:
      return UserRole.UNKNOWN;
  }
}

  
}

