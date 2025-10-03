import 'dart:io';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_phoenix/flutter_phoenix.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:tipapp/config/secrets.dart';
import 'package:tipapp/config/themes/themes.dart';
import 'package:tipapp/constants/constants.dart';
import 'package:tipapp/firebase_options.dart';
import 'package:tipapp/main_screen.dart';
import 'package:tipapp/routes/routes.dart';
import 'package:tipapp/services/auth/auth.service.dart';
import 'package:tipapp/services/core/firebase/fcm.service.dart';
import 'package:tipapp/state/auth/auth_bloc.dart';
import 'package:tipapp/state/global/global_bloc.dart';
import 'package:tipapp/state/main.dart';
import 'package:tipapp/utils/utils.dart';

import 'services/user/model/user.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (Secrets.appEnv == AppEnv.local.name) {
    HttpOverrides.global = AppHttpOverrides();
    await dotenv.load(fileName: ".env");
  }
  Secrets.load();
  List<Future> futures = [];
  if (Firebase.apps.isEmpty) {
    futures.add(
        Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform)
            .then((result) async {
      try {
        await FCMService.initialize();
      } catch (e) {
        // Log the error but don't let it prevent app startup
        if (kDebugMode) {
          print('FCM initialization error: $e');
        }
      }
    }));
  }
  futures.add(AuthService.getCurrentUser());
  final futureResults = await Future.wait(futures, eagerError: false);
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarBrightness: Brightness.light));
  SystemChrome.setPreferredOrientations(
      [DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]).then((_) {
    runApp(MultiBlocProvider(
      providers: rootBlocProviders,
      child: MyApp(
          authenticated: futureResults.last != null &&
              (futureResults.last as User).absolute()),
    ));
  });
}

class MyApp extends StatefulWidget {
  final bool authenticated;
  const MyApp({super.key, this.authenticated = true});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // bool isSessionValid = false;

  // void checkSessionValid() async {
  //   bool valid = await AuthService.isSessionValid();
  //   setState(() {
  //     isSessionValid = valid;
  //   });
  // }

  @override
  void initState() {
    super.initState();
    context.read<AuthBloc>().add(GetUserRoleFromLS());

    // checkSessionValid();
  }

  @override
  Widget build(BuildContext context) {
    return Phoenix(child: BlocBuilder<GlobalBloc, GlobalState>(
      builder: (context, globalState) {
        return MaterialApp(
            builder: FToastBuilder(),
            onGenerateTitle: (context) => AppLocalizations.of(context)!.title,
            debugShowCheckedModeBanner: false,
            theme: Themes.list[globalState.theme],
            navigatorKey: GlobalKeys.navigatorKey,
            navigatorObservers: [routeObserver],
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: Locale(globalState.locale),
            onGenerateRoute: Routes.onGenerateRoute,
            home: const MainScreen());
      },
    ));
  }
}
