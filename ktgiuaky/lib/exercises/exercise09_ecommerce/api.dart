import 'package:dio/dio.dart';
import 'product.dart';

class API {
  final dio = Dio(
    BaseOptions(
      connectTimeout: Duration(seconds: 10),
      receiveTimeout: Duration(seconds: 10),
    ),
  );

  Future<List<Product>> getAllProduct() async {
    try {
      var res = await dio.get('https://fakestoreapi.com/products');

      if (res.statusCode == 200) {
        List data = res.data;
        return data.map((json) => Product.fromJson(json)).toList();
      }
      return [];
    } catch (e) {
      print("API ERROR: $e");
      return [];
    }
  }
}

var testAPI = API();
