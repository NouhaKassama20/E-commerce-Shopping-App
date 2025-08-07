import 'package:flutter/cupertino.dart';

class WishlistModel extends ChangeNotifier{
  final String id, productName;
  final String productImage;
  final double productPrice;

  WishlistModel({
    required this.id,
    required this.productName,
    required this.productImage,
    required this.productPrice,
  });
}