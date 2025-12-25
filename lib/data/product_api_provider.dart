
import '../core/network/dioi_client.dart';
import '../core/network/endpoints.dart';

class ProductApiProvider {
  final DioClient _client = DioClient();

  Future<List<dynamic>> fetchProducts() async {
    final response = await _client.dio.get(ApiEndpoints.products);
    return response.data;
  }
}
