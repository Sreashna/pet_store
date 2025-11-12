import 'package:get/get.dart';
import 'package:pet_store/models/product.dart';

class FavouritesController extends GetxController{
  var favouriteProducts =<Product>[].obs;
  bool isFavourite(Product product){
    return favouriteProducts.any((p)=> p.id == product.id);
  }
  void toggleFavourite(Product product){
    if (isFavourite(product)){
      favouriteProducts.removeWhere((p)=> p.id == product.id);
      Get.snackbar("Favourite", "${product.name} removed from favourites",snackPosition: SnackPosition.BOTTOM);
    }
    else{
      favouriteProducts.add(product);
      Get.snackbar("Favourite", "${product.name} Added to favourites",snackPosition: SnackPosition.BOTTOM);
    }
  }
}