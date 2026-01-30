import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:heimwatt_flutter/ui/bloc/contact_bloc.dart';
import 'package:heimwatt_flutter/ui/bloc/deal_bloc.dart';
import 'package:heimwatt_flutter/ui/bloc/deals_bloc.dart';
import 'app_router.dart';
import 'core/firebase/auth_service.dart';
import 'core/firebase/firebase_bootstrap.dart';
import 'core/injectable_config.dart';
import 'ui/theme/theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  configureDependencies();
  await initFirebase();
  if (kIsWeb) {
    await FirebaseAuth.instance.setPersistence(Persistence.LOCAL);
  }
  await AuthService.instance.bootstrap(); // start listeners, analytics, etc.
  final router = buildAppRouter(AuthService.instance);
  runApp(
    EasyLocalization(
        supportedLocales: const [Locale('en'), Locale('de')],
        path: 'assets/translations',
        fallbackLocale: const Locale('en'),
        useFallbackTranslations: true,
        child: MultiBlocProvider(providers: [
            BlocProvider(
            create: (_) => getIt<DealsBloc>()),
          BlocProvider(
              create: (_) => getIt<DealBloc>()),
          BlocProvider(
              create: (_) => getIt<ContactBloc>()),

        ],
      child: MyApp(router: router))
    ),
  );
}


class MyApp extends StatelessWidget {
  const MyApp({super.key, required this.router});
  final GoRouter router;


  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      // Use dark or light theme based on system setting.
      themeMode: ThemeMode.light,
      routerConfig: router,
    );
  }
}

