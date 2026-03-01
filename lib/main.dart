import 'package:app5_isep/app_state.dart';
import 'package:app5_isep/utile/routeur.dart';
import 'package:app5_isep/utile/theme_perso.dart';
import 'package:app5_isep/views/page_accueil.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:provider/provider.dart';

void main() {
  AppState appState = AppState();
  runApp(
    ChangeNotifierProvider(
      create: (context) => appState,
      child: MonApplication(),
    ),
  );
}

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    print("construction de l'application");
    context.watch<AppState>(); // s'abonner Monpplication a AppState
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: Routeur.routeInitial,
      routes: Routeur.routes,
      onUnknownRoute: (settings) =>
          MaterialPageRoute(builder: (context) => PageAccueil()),

      locale: Locale('fr', 'FR'),
      supportedLocales: [Locale('fr', 'FR'), Locale('en', 'US')],
      localizationsDelegates: [
        GlobalWidgetsLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemePerso.modeClair,
      darkTheme: ThemePerso.modeSombre,
      // la selection du theme
      themeMode: AppState().themeChoisi ?? ThemeMode.system,
    );
  }
}
