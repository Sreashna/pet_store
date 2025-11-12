import 'package:get/get.dart';
import 'package:pet_store/models/category.dart';
import 'package:pet_store/models/product.dart';
import 'package:pet_store/service/data_service.dart';

class ProductController extends GetxController {
  final categories = <Category>[].obs;
  final specialDeals = <Product>[].obs;
  final productsMap = <String, List<Product>>{}.obs;
  final searchResults = <Product>[].obs;
  final isSearching = false.obs;

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  Future<void> loadData() async {
    final data = await DataService().loadJson();

    // Categories
    final cats = (data['categories'] as List)
        .map((e) => Category.fromJson(e))
        .toList();
    categories.assignAll(cats);

    final deals = (data['specialDeals'] as List)
        .map((e) => Product.fromJson(e))
        .toList();
    specialDeals.assignAll(deals);

    final productsData = data['products'] as Map<String, dynamic>;
    productsData.forEach((key, value) {
      final prods =
      (value as List).map((e) => Product.fromJson(e)).toList();
      productsMap[key] = prods;
    });
  }

  List<Product> getProductsByCategory(String categoryName) {
    switch (categoryName.toLowerCase()) {
      case "dog food":
        return productsMap["dog_food"] ?? [];
      case "cat food":
        return productsMap["cat_food"] ?? [];
      case "supplements":
        return productsMap["supplements"] ?? [];
      case "toys":
        return productsMap["toys"] ?? [];
      case "grooming":
        return productsMap["grooming"] ?? [];
      default:
        return [];
    }
  }
  void searchProducts(String query) {
    if (query.isEmpty) {
      searchResults.clear();
      isSearching.value = false;
      return;
    }

    isSearching.value = true;
    final allProducts = productsMap.values.expand((list) => list).toList();

    searchResults.value = allProducts
        .where((p) => p.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }

}
