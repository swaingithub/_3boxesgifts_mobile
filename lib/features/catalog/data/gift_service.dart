import '../../../core/models/product.dart';
import 'mock_data.dart';

class GiftService {
  static Future<List<Product>> fetchGifts() async {
    // Simulate network delay for a premium experience
    await Future.delayed(const Duration(seconds: 2));
    
    // In a real app, this would be an API call
    // return ApiClient.get('/products');
    
    return MockData.products;
  }
}
