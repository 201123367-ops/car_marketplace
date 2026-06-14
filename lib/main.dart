import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'core/constants.dart';
import 'providers/marketplace_provider.dart';
import 'screens/main_shell.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const CarMarketplaceApp());
}

class CarMarketplaceApp extends StatelessWidget {
  const CarMarketplaceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => MarketplaceProvider()..init(),
      child: Consumer<MarketplaceProvider>(
        builder: (context, provider, child) {
          return MaterialApp(
            title: 'AutoSphere | Car Marketplace',
            debugShowCheckedModeBanner: false,
            locale: provider.currentLocale,
            supportedLocales: const [
              Locale('en', ''),
              Locale('ar', ''),
              Locale('ckb', ''),
            ],
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
              KurdishMaterialLocalizationsDelegate(),
              KurdishCupertinoLocalizationsDelegate(),
              KurdishWidgetsLocalizationsDelegate(),
            ],
            themeMode: ThemeMode.dark, // Default to a gorgeous dark theme
            darkTheme: ThemeData(
              useMaterial3: true,
              brightness: Brightness.dark,
              scaffoldBackgroundColor: AppColors.background,
              primaryColor: AppColors.primary,
              colorScheme: const ColorScheme.dark(
                primary: AppColors.primary,
                secondary: AppColors.secondary,
                background: AppColors.background,
                surface: AppColors.surface,
                error: AppColors.danger,
              ),
              textTheme: GoogleFonts.outfitTextTheme(
                ThemeData.dark().textTheme.apply(
                  bodyColor: AppColors.text,
                  displayColor: AppColors.text,
                ),
              ),
              cardTheme: CardThemeData(
                color: AppColors.surface,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                elevation: 4,
              ),
              appBarTheme: const AppBarTheme(
                backgroundColor: AppColors.background,
                elevation: 0,
                scrolledUnderElevation: 0,
                iconTheme: IconThemeData(color: AppColors.text),
                titleTextStyle: TextStyle(
                  color: AppColors.text,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              bottomNavigationBarTheme: const BottomNavigationBarThemeData(
                backgroundColor: AppColors.surface,
                selectedItemColor: AppColors.primaryLight,
                unselectedItemColor: AppColors.textMuted,
                type: BottomNavigationBarType.fixed,
                elevation: 8,
              ),
              sliderTheme: SliderThemeData(
                activeTrackColor: AppColors.primary,
                inactiveTrackColor: AppColors.surfaceLight,
                thumbColor: AppColors.secondary,
                overlayColor: AppColors.primary.withOpacity(0.2),
              ),
              chipTheme: ChipThemeData(
                backgroundColor: AppColors.surface,
                selectedColor: AppColors.primary.withOpacity(0.3),
                side: BorderSide.none,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            home: const MainShell(),
          );
        },
      ),
    );
  }
}

class KurdishMaterialLocalizationsDelegate extends LocalizationsDelegate<MaterialLocalizations> {
  const KurdishMaterialLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => locale.languageCode == 'ckb' || locale.languageCode == 'ku';

  @override
  Future<MaterialLocalizations> load(Locale locale) {
    return GlobalMaterialLocalizations.delegate.load(const Locale('ar'));
  }

  @override
  bool shouldReload(LocalizationsDelegate<MaterialLocalizations> old) => false;
}

class KurdishCupertinoLocalizationsDelegate extends LocalizationsDelegate<CupertinoLocalizations> {
  const KurdishCupertinoLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => locale.languageCode == 'ckb' || locale.languageCode == 'ku';

  @override
  Future<CupertinoLocalizations> load(Locale locale) {
    return GlobalCupertinoLocalizations.delegate.load(const Locale('ar'));
  }

  @override
  bool shouldReload(LocalizationsDelegate<CupertinoLocalizations> old) => false;
}

class KurdishWidgetsLocalizationsDelegate extends LocalizationsDelegate<WidgetsLocalizations> {
  const KurdishWidgetsLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => locale.languageCode == 'ckb' || locale.languageCode == 'ku';

  @override
  Future<WidgetsLocalizations> load(Locale locale) {
    return GlobalWidgetsLocalizations.delegate.load(const Locale('ar'));
  }

  @override
  bool shouldReload(LocalizationsDelegate<WidgetsLocalizations> old) => false;
}
