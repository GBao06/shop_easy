import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:shop_easy/core/theme/app_theme.dart';
import 'package:shop_easy/core/theme/theme_controller.dart';
import 'package:shop_easy/features/auth/presentation/screens/login.dart';

class ShopEasyApp extends StatelessWidget {
  const ShopEasyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([
        isDarkModeNotifier,
        textScaleNotifier,
        localeNotifier,
      ]),
      builder: (context, _) {
        return MaterialApp(
          title: 'ShopEasy',
          debugShowCheckedModeBanner: false,
          themeAnimationDuration: Duration.zero,
          locale: localeNotifier.value,
          supportedLocales: const [Locale('vi'), Locale('en')],
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode:
              isDarkModeNotifier.value ? ThemeMode.dark : ThemeMode.light,
          builder: (context, child) {
            return MediaQuery(
              data: MediaQuery.of(context).copyWith(
                textScaler: TextScaler.linear(textScaleNotifier.value),
              ),
              child: child ?? const SizedBox.shrink(),
            );
          },
          home: const LoginScreen(),
        );
      },
    );
  }
}