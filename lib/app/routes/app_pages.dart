import 'package:get/get.dart';
import '../../presentation/product/view/product_details.dart';
import '../../presentation/product/view/product_view.dart';
import '../binding/product_binding.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.PRODUCT,
      page: () => const ProductView(),
      binding: ProductBinding(),
    ),
    GetPage(
      name: AppRoutes.PRODUCT_DETAIL,
      page: () => const ProductDetailView(),
    ),
  ];
}
