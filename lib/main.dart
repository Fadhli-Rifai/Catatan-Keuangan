import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'firebase_options.dart';
import 'pages/login_page.dart';

// [WAJIB] Import paket lokalisasi
import 'package:flutter_localizations/flutter_localizations.dart';

// [WAJIB] Import hasil generate ARB (Pastikan path ini benar)
import '../l10n/app_localizations.dart';

// 1. Notifier Global untuk Tema
final ValueNotifier<ThemeMode> themeNotifier =
    ValueNotifier(ThemeMode.light);

// 2. [BARU] Notifier Global untuk Bahasa (Default 'id')
final ValueNotifier<Locale> languageNotifier =
    ValueNotifier(const Locale('id'));

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final prefs = await SharedPreferences.getInstance();

  // Load Tema
  final isDarkMode = prefs.getBool('is_dark_mode') ?? false;
  themeNotifier.value =
      isDarkMode ? ThemeMode.dark : ThemeMode.light;

  // [BARU] Load Bahasa
  final String savedLang =
      prefs.getString('language_code') ?? 'id';
  languageNotifier.value = Locale(savedLang);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static FirebaseAnalytics analytics =
      FirebaseAnalytics.instance;

  @override
  Widget build(BuildContext context) {
    // Nested ValueListenableBuilder: Tema -> Bahasa
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (context, currentMode, child) {
        return ValueListenableBuilder<Locale>(
          valueListenable: languageNotifier,
          builder: (context, currentLocale, child) {
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              title: 'Catatan Keuangan',

              // Konfigurasi Tema
              themeMode: currentMode,
              theme: ThemeData(
                colorScheme: ColorScheme.fromSeed(
                  seedColor: Colors.deepPurple,
                  brightness: Brightness.light,
                ),
                useMaterial3: true,
              ),
              darkTheme: ThemeData(
                colorScheme: ColorScheme.fromSeed(
                  seedColor: Colors.deepPurple,
                  brightness: Brightness.dark,
                ),
                useMaterial3: true,
              ),

              // [BARU] Konfigurasi Bahasa / Lokalisasi
              locale: currentLocale,
              localizationsDelegates: const [
                AppLocalizations.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
              ],
              supportedLocales: const [
                Locale('id', ''),
                Locale('en', ''),
              ],

              navigatorObservers: [
                FirebaseAnalyticsObserver(
                  analytics: analytics,
                ),
              ],

              home: const LoginPage(),
            );
          },
        );
      },
    );
  }
}