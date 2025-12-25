import '../../data/product_model.dart';
import '../../data/product_repository.dart';


class GetProductsUseCase {
  final ProductRepository repository;

  GetProductsUseCase(this.repository);

  Future<List<ProductModel>> execute() {
    return repository.getProducts();
  }
}
