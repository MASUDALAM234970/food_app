import 'package:food_app/app/modules/profile_screen/controllers/profile_screen_controlle.dart';
import 'package:get/get.dart';

class ProfileScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(ProfileScreenController());
  }
}
