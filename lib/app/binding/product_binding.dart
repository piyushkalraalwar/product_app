import 'package:get/get.dart';

import '../../data/product_api_provider.dart';
import '../../data/product_repository.dart';
import '../../domain/use_case/get_product_usecase.dart';
import '../../presentation/product/view_models/product_controller.dart';


class ProductBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ProductApiProvider());
    Get.lazyPut(() => ProductRepository(Get.find()));
    Get.lazyPut(() => GetProductsUseCase(Get.find()));
    Get.lazyPut(() => ProductController(Get.find()));
  }
}
