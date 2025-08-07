import 'package:flutter/cupertino.dart';
import '../models/wishList_Model.dart';
import 'package:uuid/uuid.dart';

class WishlistProvider extends ChangeNotifier{
  final Map<String, WishlistModel> wishlistItems = {};

  Map<String,WishlistModel> get getWishlistItems{
    return wishlistItems;
  }

  bool IsProductInWishlist({required String productName})
  {
    return wishlistItems.containsKey(productName);
  }

  //when the heart button is selected, add the coresponding product to the wishlis,
  //if the heart btn is pressed again, the product will removed from the wishlist.
  void addOrRemovewishlist({required String productName, required String productImage, required double productPrice,})
  {
    if(wishlistItems.containsKey(productName)){
      wishlistItems.remove(productName);
    }else{
      wishlistItems.putIfAbsent(
          productName,
          () => WishlistModel(
            //predefined method to initialize the product id with unique value.
            id: const Uuid().v4(),
            productName: productName,
            productImage: productImage,
            productPrice: productPrice,
          ),
      );
    }
    // to change the state of the wishlist.
    notifyListeners();
  }

  void clearLocalWishlist()
  {
    wishlistItems.clear();
    notifyListeners();
  }
}