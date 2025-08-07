import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:provider/provider.dart';

import '../../providers/wishlist_provider.dart';

class heartButtonWidget extends StatefulWidget {
  final double size;
  final Color color;
  final String productName;
  final String productImage;
  final double productPrice;
  const heartButtonWidget({super.key,
    this.size=22,
    this.color= Colors.transparent,
    required this.productName,
    required this.productImage,
    required this.productPrice}
      );

  @override
  State<heartButtonWidget> createState() => heartButtonWidgetState();
}

class  heartButtonWidgetState extends State<heartButtonWidget> {
  @override
  Widget build(BuildContext context) {
    final wishlistProvider = context.watch<WishlistProvider>();
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        //it is given a color different each call
        color: widget.color,
      ),
      child: IconButton(
          style: IconButton.styleFrom(
            shape: CircleBorder(),
          ),
          onPressed: (){
            wishlistProvider.addOrRemovewishlist(
                productName: widget.productName,
                productImage: widget.productImage,
                productPrice: widget.productPrice,
            );
          },
          icon: Icon(
              wishlistProvider.IsProductInWishlist(productName: widget.productName)?
              IconlyBold.heart:
              IconlyLight.heart,
            size: widget.size,
            color: wishlistProvider.IsProductInWishlist(productName: widget.productName)?
                   Colors.red
                   : Colors.grey,
          )
      ),
    );
  }
}