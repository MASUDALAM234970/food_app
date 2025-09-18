import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../../routes/app_pages.dart';


class SplashScreenController extends GetxController {

  @override
  void onInit() {
    super.onInit();
    // Fullscreen (immersive)
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);


    Future.delayed(const Duration(seconds: 5), () {
      Get.offAllNamed(Routes.BOTTOM_NAVBAR);
    });
  }

  @override
  void onClose() {
    // UI restore
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.manual,
      overlays: SystemUiOverlay.values,
    );
    super.onClose();
  }
}
