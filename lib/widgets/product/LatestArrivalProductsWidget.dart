import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';

import '../../screens/inner_screens/product_details.dart';
import 'heart_btn_widget.dart';

class ProductWidget extends StatefulWidget {
  const ProductWidget({
    super.key,
    required this.productImage,
    required this.productTitle,
    required this.productPrice,
    required this.description,
    required this.color,
    required this.category, required this.rating,
  });

  final String productImage;
  final String productTitle;
  final double productPrice;
  final String description;
  final List<String> color;
  final String category;
  final int rating;

  @override
  State<ProductWidget> createState() => _ProductWidgetState();
}

class _ProductWidgetState extends State<ProductWidget> {
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return SizedBox(
      width: 180, // Fixed width for consistent sizing
      child: Padding(
        padding: const EdgeInsets.all(3.0),
        //makes widgets tappable, gives feedback when pressing.
        child: InkWell(
          borderRadius: BorderRadius.circular(16.0),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProductDetails(
                    productImage: widget.productImage,
                    productTitle: widget.productTitle,
                    productPrice: widget.productPrice,
                    description: widget.description,
                    color: widget.color,
                    category: widget.category,
                    rating: 0,
                  ),
                ),
              );
            },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Product Image
              ClipRRect(
                borderRadius: BorderRadius.circular(16.0),
                //allows to do animation when the image is loaded, display an icon for error handling...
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