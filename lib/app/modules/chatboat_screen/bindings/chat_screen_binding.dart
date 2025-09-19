// Binding Class
import 'package:get/get.dart';

import '../controllers/chat_screen_cotrollers.dart';

class CustomerSupportBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<CustomerSupportController>(
          () => CustomerSupportController(),
    );
  }
}