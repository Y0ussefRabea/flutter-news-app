import 'package:flutter/material.dart';
import 'package:session18/UI/home/search_screen.dart';
import 'package:session18/app_utils/app_routes.dart';
import 'package:session18/app_utils/app_theme.dart';
import 'package:session18/UI/home/home_screen.dart';
import 'package:provider/provider.dart';
import 'package:session18/providers/app_language_provider.dart';
import 'package:session18/providers/app_theme_provider.dart';
import 'l10n/app_localizations.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AppLanguageProvider()),
        ChangeNotifierProvider(create: (context) => AppThemeProvider(),)
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    var languageProvider=Provider.of<AppLanguageProvider>(context);
    var themeProvider=Provider.of<AppThemeProvider>(context);
    return MaterialApp(
      initialRoute: AppRoutes.homeRouteName,
      routes: {
        AppRoutes.homeRouteName:(context)=>HomeScreen(),
        AppRoutes.searchRouteName:(context)=>SearchScreen()
      },
      debugShowCheckedModeBanner: false,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: Locale(languageProvider.appLanguage),
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode:themeProvider.appTheme,
    );
  }
}
