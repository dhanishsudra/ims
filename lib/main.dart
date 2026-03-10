import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:ims/binding/main_navigation_binding.dart';
import 'package:ims/routes/app_pages.dart';
import 'package:ims/routes/app_routes.dart';
import 'package:ims/theme/app_theme.dart';
void main() {
  runApp(const MyApp());
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Inventra',
      theme: AppTheme.dark,
      debugShowCheckedModeBanner: false,
      initialBinding: MainNavigationBinding(),
      initialRoute: AppRoutes.mainNavigation,
      getPages: AppPages.pages,
    );
  }
}
