import 'package:flutter/material.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:warung_madura_gmedia/common/data/model/cart_model.dart';
import 'package:warung_madura_gmedia/common/data/model/product_model.dart';
import 'package:warung_madura_gmedia/common/gen/fonts.gen.dart';
import 'package:warung_madura_gmedia/injector.dart';
import 'package:warung_madura_gmedia/screen/auth/presentation/screen/splash_screen.dart';
import 'package:warung_madura_gmedia/theme/color.dart';

void main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  // Initialize for Indonesian (id_ID), or you can use 'en_US' etc.
  await initializeDateFormatting('id_ID');

  final appDocumentDirectory = await getApplicationDocumentsDirectory();
  await Hive.initFlutter(appDocumentDirectory.path);
  Hive.registerAdapter(CartModelAdapter());
  Hive.registerAdapter(ProductModelAdapter());
  injectorSetup();
  injectorControllers();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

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
          home: const SplashScreen(),
        );
      },
    );
  }
}
