import 'package:get/get.dart';
import '../controllers/qr_generator_controller.dart';

class QrGeneratorBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<QrGeneratorController>(() => QrGeneratorController());
  }
}
