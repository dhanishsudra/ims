import 'package:get/get.dart';
import 'package:ims/modules/navigation/main_navigation_screen.dart';
import 'package:ims/routes/app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(name: AppRoutes.mainNavigation, page: () =>  const MainNavigationScreen()),
  ];
}