import 'package:final_kody_test/ui/routing/screen_routes.dart';
import 'package:final_kody_test/ui/utils/const/app_constant.dart';
import 'package:final_kody_test/ui/utils/theme/app_colors.dart';
import 'package:final_kody_test/ui/utils/widgets/app_snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:injectable/injectable.dart';



import 'framework/dependency_injection/inject.dart';
import 'framework/utils/session.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  configureDependencies(environment: Environment.dev);
  await Hive.initFlutter();
  await Hive.openBox(Session.sessionBoxName);
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    AppConstant.globalRef = ref;
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      splitScreenMode: true,
      minTextAdapt: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          scaffoldMessengerKey: AppSnackBar.snackBarKey,
          theme: ThemeData(
            primaryColor: AppColors.primaryLightColor,
            scaffoldBackgroundColor: AppColors.scaffoldBgColor,
            dividerColor: AppColors.dividerColor1,
          ),
          routes: ScreenRoutes.routes,
          initialRoute: ScreenRoutes.initialRoute,
          navigatorKey: ScreenRoutes.navKey,
        );
      },
    );
  }
}
