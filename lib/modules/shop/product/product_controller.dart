import 'package:flutter/foundation.dart';
import 'package:flutter_project_getx/core/db/local_database.dart';
import 'package:flutter_project_getx/modules/shop/product/product_model_localdata.dart';
import 'package:get/get.dart';

class ProductController extends GetxController {
  var products = <Product>[].obs;
  final dbSqflite = LocalDataBase();

  @override
  void onInit() {
    super.onInit();
    loadProducts();
  }

  Future<void> loadProducts() async {
    try {
      final data = await dbSqflite.getProducts();
      products.value = data;
    } catch (e) {
      debugPrint('Failed to load products: $e');
    }
  }

  Future<void> addProduct(String name, double price) async {
    try {
      await dbSqflite.insertProduct(Product(name: name, price: price));
      await loadProducts();
    } catch (e) {
      debugPrint('Failed to add product: $e');
    }
  }

  Future<void> deleteProduct(int id) async {
    try {
      await dbSqflite.deleteProduct(id);
      await loadProducts();
    } catch (e) {
      debugPrint('Failed to delete product: $e');
    }
  }
}
