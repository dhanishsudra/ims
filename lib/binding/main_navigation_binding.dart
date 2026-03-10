import 'package:get/get.dart';
import 'package:ims/modules/navigation/navigation_controller.dart';

class MainNavigationBinding extends Bindings{
  @override
  void dependencies(){
    Get.put(NavigationController());
  }
}