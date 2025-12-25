import 'package:productlist/data/product_api_provider.dart';
import 'package:productlist/data/product_model.dart';



class ProductRepository {
  final ProductApiProvider apiProvider;

  ProductRepository(this.apiProvider);

  Future<List<ProductModel>> getProducts() async {
    final data = await apiProvider.fetchProducts();
    return data.map((e) => ProductModel.fromJson(e)).toList();
  }
}
