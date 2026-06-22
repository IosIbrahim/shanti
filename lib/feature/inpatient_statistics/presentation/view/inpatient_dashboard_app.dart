import 'dart:ui' as ui;

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../core/di/di.dart';
import '../../../../core/resources/language_manager.dart';
import '../../../../core/theme/app_colors.dart';
import 'inpatient_statistics_screen.dart';

/// Standalone dev entrypoint for running just the inpatient_statistics dashboard:
///
/// ```
/// flutter run -t lib/feature/inpatient_statistics/presentation/view/inpatient_dashboard_app.dart
/// ```
///
/// The production app is launched from `lib/main.dart`.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await initAppModule();
  runApp(EasyLocalization(
    supportedLocales: const [ARABIC_LOCALE, ENGLISH_LOCALE],
    path: ASSET_PATH_LOCALIZATION,
    child: const InpatientDashboardApp(),
  ));
}

class InpatientDashboardApp extends StatelessWidget {
  const InpatientDashboardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PrimeCare',
      debugShowCheckedModeBanner: false,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      builder: (context, child) {
        return Directionality(
          textDirection:
              context.isArabic ? ui.TextDirection.rtl : ui.TextDirection.ltr,
          child: child!,
        );
      },
      theme: ThemeData(
        fontFamily: 'Inter',
        scaffoldBackgroundColor: AppColors.scaffoldBg,
      ),
      home: const InpatientStatisticsScreen(),
    );
  }
}
