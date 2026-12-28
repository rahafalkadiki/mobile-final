import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/product.dart';
import 'api_key.dart';

class ProductService {
  static const _base = 'https://api.rawg.io/api/games';

  Future<List<Product>> getProducts() async {
    final data = await _get('$_base?key=$rawgApiKey');
    return (data['results'] as List).map((e) => Product.fromJson(e)).toList();
  }

  Future<Product> getProduct(int id) async {
    return Product.fromJson(await _get('$_base/$id?key=$rawgApiKey'));
  }

  Future<Map<String, dynamic>> _get(String url) async {
    final response = await http.get(Uri.parse(url)).timeout(const Duration(seconds: 15));
    if (response.statusCode != 200) {
      throw Exception('Request failed: ${response.statusCode}');
    }
    return jsonDecode(response.body);
  }
}
