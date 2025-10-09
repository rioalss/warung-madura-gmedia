import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:warung_madura_gmedia/common/gen/fonts.gen.dart';
import 'package:warung_madura_gmedia/screen/auth/presentation/screen/onboarding_screen.dart';
import 'package:warung_madura_gmedia/theme/color.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(393, 852),
      builder: (context, child) {
        return GetMaterialApp(
          title: 'Warung Madura GMEDIA',
          locale: const Locale('id', 'ID'),
          defaultTransition: Transition.fade,
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            scaffoldBackgroundColor: Colors.white,
            appBarTheme: const AppBarTheme(
              backgroundColor: Colors.white,
            ),
            visualDensity: VisualDensity.adaptivePlatformDensity,
            fontFamily: FontFamily.plusJakartaSans,
            colorScheme: ColorScheme.fromSeed(seedColor: BaseColor.blue400),
            useMaterial3: true,
          ),
          navigatorObservers: [
            FlutterSmartDialog.observer,
          ],
          builder: (context, child) => FlutterSmartDialog(
            child: MediaQuery(
              data: MediaQuery.of(context)
                  .copyWith(textScaler: const TextScaler.linear(1)),
              child: child!,
            ),
          ),
          home: const OnboardingScreen(),
        );
      },
    );
  }
}
