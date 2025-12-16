import 'package:dio/dio.dart';
import 'product.dart';

class API {
  final Dio dio = Dio();

  Future<List<Product>> getAllProduct() async {
    const String url = 'https://fakestoreapi.com/products';

    try {
      final response = await dio.get(url);

      if (response.statusCode == 200) {
        List data = response.data;

        return data
            .map((json) => Product.fromJson(json))
            .toList();
      } else {
        print("Lỗi API: ${response.statusCode}");
        return [];
      }
    } catch (e) {
      print("Lỗi kết nối API: $e");
      return [];
    }
  }
}

// Dùng chung toàn app
final testAPI = API();
