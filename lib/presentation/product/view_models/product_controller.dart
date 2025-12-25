import 'package:get/get.dart';
import '../../../core/utils/storage.dart';
import '../../../data/product_model.dart';
import '../../../domain/use_case/get_product_usecase.dart';


class ProductController extends GetxController {
  final GetProductsUseCase useCase;
  final FavouriteStorage storage = FavouriteStorage();

  ProductController(this.useCase);

  var products = <ProductModel>[].obs;
  var isLoading = true.obs;
  var favouriteIds = <int>[].obs;

  @override
  void onInit() {
    loadFavourites();
    fetchProducts();
    super.onInit();
  }

  void loadFavourites() {
    favouriteIds.value = storage.getFavourites();
  }

  void toggleFavourite(int productId) {
    if (favouriteIds.contains(productId)) {
      favouriteIds.remove(productId);
    } else {
      favouriteIds.add(productId);
    }
    storage.saveFavourites(favouriteIds);
  }

  bool isFavourite(int id) {
    return favouriteIds.contains(id);
  }

  void fetchProducts() async {
    try {
      isLoading(true);
      products.value = await useCase.execute();
      print(products.value.length);
    } finally {
      isLoading(false);
    }
  }
}
