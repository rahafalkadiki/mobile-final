import 'package:flutter/foundation.dart';
import '../models/product.dart';
import '../services/product_service.dart';

class ProductsProvider extends ChangeNotifier {
  final _service = ProductService();

  List<Product> _products = [];
  String _query = '';
  bool isLoading = false;
  bool hasError = false;

  Product? selected;
  int? selectedId;
  bool isLoadingDetails = false;
  bool hasDetailsError = false;

  List<Product> get products => _products
      .where((p) => p.title.toLowerCase().contains(_query.toLowerCase()))
      .toList();

  void search(String text) {
    _query = text;
    notifyListeners();
  }

  Future<void> loadProducts() async {
    isLoading = true;
    hasError = false;
    notifyListeners();
    try {
      _products = await _service.getProducts();
    } catch (_) {
      hasError = true;
    }
    isLoading = false;
    notifyListeners();
  }

  Future<void> loadProduct(int id) async {
    selectedId = id;
    selected = null;
    isLoadingDetails = true;
    hasDetailsError = false;
    notifyListeners();
    try {
      final product = await _service.getProduct(id);
      if (id != selectedId) return; // the user already opened another one
      selected = product;
    } catch (_) {
      if (id != selectedId) return;
      hasDetailsError = true;
    }
    isLoadingDetails = false;
    notifyListeners();
  }
}
