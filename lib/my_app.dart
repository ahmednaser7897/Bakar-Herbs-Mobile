import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bakar_herbs/core/app_cubit/app_cubit.dart';
import 'package:bakar_herbs/core/app_router.dart';

import 'core/app_cubit/app_state.dart';
import 'core/theme_manager.dart';
import 'core/di/di.dart';

GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class MyApp extends StatefulWidget {
  static late bool isDark;
  static late BuildContext appContext;
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [BlocProvider(create: (context) => getIt<AppCubit>())],
      child: BlocBuilder<AppCubit, AppState>(
        builder: (context, local) {
          MyApp.appContext = context;
          var cubit = getIt<AppCubit>();
          MyApp.isDark = cubit.isDark;
          return MaterialApp(
            navigatorKey: navigatorKey,
            debugShowCheckedModeBanner: false,
            onGenerateTitle: (context) {
              MyApp.appContext = context;
              return "Bakar Herbs".tr();
            },
            theme: lightTheme(),
            // Dark status bar icons over the cream background. A dark screen,
            // like the splash, asks for light ones itself.
            builder: (context, child) => AnnotatedRegion<SystemUiOverlayStyle>(
              value: SystemUiOverlayStyle.dark,
              child: child!,
            ),
            locale: cubit.locale,
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            onGenerateRoute: AppRouter.generatedRoute,
            initialRoute: Routes.splash,
            onGenerateInitialRoutes: (String initialRoute) {
              return [
                AppRouter.generatedRoute(
                  const RouteSettings(name: Routes.splash),
                ),
              ];
            },
          );
        },
      ),
    );
  }
}
