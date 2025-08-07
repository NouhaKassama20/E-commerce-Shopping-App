import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:online_stores_app/widgets/product/heart_btn_widget.dart';
import '../../main.dart';
import '../../screens/inner_screens/Edit.dart';


class wishListProductWidget extends StatefulWidget {
  const wishListProductWidget({
    super.key,
    required this.productImage,
    required this.productTitle,
    required this.productPrice,
    required this.description,
    required this.color,
    required this.category,
    required this.rating,
    required this.stockQnt,
  });

  final String productImage;
  final String productTitle;
  final double productPrice;
  final String description;
  final List<String> color;
  final List<String> category;
  final int rating;
  final int stockQnt;

  @override
  State<wishListProductWidget> createState() => wishListProductWidgetState();
}

class wishListProductWidgetState extends State<wishListProductWidget> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return SizedBox(
      width: 180, // Fixed width for consistent sizing
      child: Padding(
        padding: const EdgeInsets.all(3.0),
        child: InkWell(
          borderRadius: BorderRadius.circular(16.0),
          onTap: () {
            final productToEdit = Product(
                widget.productTitle,
                widget.description,
                widget.productPrice,
                widget.color,
                widget.productImage,
                widget.rating,
                widget.stockQnt
            );
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>EditProductPage(product: productToEdit,),
              ),
            );
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Product Image
              ClipRRect(
                borderRadius: BorderRadius.circular(16.0),
                child: FancyShimmerImage(
                  imageUrl: widget.productImage, // Changed to widget.
                  width: double.infinity,
                  height: size.height * 0.15, // Reduced height
                  boxFit: BoxFit.cover,
                  errorWidget: const Icon(Icons.error_outline, size: 50),
                ),
              ),
              const SizedBox(height: 8.0),

              // Product Title
              Row(
                children: [
                  Flexible(
                    flex: 5,
                    child: Text(
                      widget.productTitle, // Changed to widget.
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Flexible(
                    flex: 5,
                    child:heartButtonWidget(
                      productName: widget.productTitle,
                      productImage: widget.productImage,
                      productPrice: widget.productPrice,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4.0),
              // Product Price
              Text(
                "\$${widget.productPrice}", // Changed to widget.
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue.shade700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}