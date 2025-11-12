import 'package:get/get.dart';
import '../models/product.dart';

class CartController extends GetxController {
  final items = <Product>[].obs;

  void addToCart(Product p) {
    items.add(p);
  }

  void removeFromCart(Product p) {
    items.remove(p);
  }

  int get count => items.length;

  double get total => items.fold(0, (sum, item) => sum + item.price);
}
