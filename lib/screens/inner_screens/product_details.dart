import 'package:fancy_shimmer_image/fancy_shimmer_image.dart';
import 'package:flutter/material.dart';
import 'package:online_stores_app/screens/inner_screens/ratings_reviews.dart';
import 'package:online_stores_app/widgets/product/heart_btn_widget.dart';
import 'package:shimmer/shimmer.dart';

class ProductDetails extends StatefulWidget {
  static const routeName="/ProductDetails";
  final String productImage;
  final String productTitle;
  final double productPrice;
  final String description;
   int rating;

  final List<String> color;
  final String category;

   ProductDetails({super.key,
    required this.productImage,
    required this.productTitle,
    required this.productPrice,
    required this.description,
    required this.color,
    required this.category,
    required this.rating});

  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  double _size = 20;
  void _setRatingAsOne() {
    setState(() {
      this.widget.rating = (widget.rating == 1) ? 0 : 1;
    }); }
  void _setRatingAsTwo() {
    setState(() {
      this.widget.rating = (widget.rating == 2) ? 1 : 2;
    });}
  void _setRatingAsThree() {
    setState(() {
      this.widget.rating = (widget.rating == 3) ? 2 : 3;
    });}
  @override
  Widget build(BuildContext context) {
    Size size=MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Center(
          child: Shimmer.fromColors(
            baseColor: Colors.purple,
            highlightColor: Colors.red,
            child: const Text(
              "MCFP store app",
              style: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold), // Added style
            ),
          ),
        ),
        actions: const <Widget>[
          Icon(
            Icons.shopping_cart,
            color: Colors.black,
            size: 30,
          ),
        ],
      ),
      body:Column(
        children: [
          FancyShimmerImage(
            imageUrl: widget.productImage,
            height: size.height * 0.30,
            width: double.infinity,
            boxFit: BoxFit.contain,
          ),
          SizedBox(
            height: 20,
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Row(
                  //crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      widget.productTitle,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(
                      width: 50,
                    ),
                    Text(
                      "${widget.productPrice}\$",
                       style: TextStyle(
                         color: Colors.purple,
                         fontSize: 20,
                         fontWeight: FontWeight.bold,
                       ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 30),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      heartButtonWidget(
                        productName: widget.productTitle,
                        productImage: widget.productImage,
                        productPrice: widget.productPrice,
                        color: Colors.purple,
                      ),
                      SizedBox(
                        width: 10,
                      ),
                      Expanded(
                        child: SizedBox(
                          height: kBottomNavigationBarHeight-10,
                          child: ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.purple,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(30),
                                ),
                              ),
                              onPressed: (){},
                              icon: Icon(Icons.add_shopping_cart_outlined,color: Colors.white,),
                              label: Text("Add to cart"),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(
                  height: 25,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                        "About this item:",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                    ),
                    Text(
                        widget.category,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 25,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                        "Description: ",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      widget.description,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 25,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Colors: ",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 30, // Adjust height as needed
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: widget.color.length, // Your list of colors
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.only(right: 8),
                        child: Container(
                          width: 90,
                          height: 50,
                          child: Text(
                              widget.color[index],
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              )
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Ratings & Reviews',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => RatingReviewScreen(),
                          ),
                        );
                      },
                      child: Text('See All'),
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.max,
                  children: <Widget>[
                    Container(
                      padding: EdgeInsets.all(0),
                      child: IconButton(
                        icon: (
                            this.widget.rating >= 1?
                            Icon(
                              Icons.star,
                              size: _size,)
                                : Icon(
                              Icons.star_border,
                              size: _size,)
                        ),
                        color: Colors.pink[500],
                        onPressed: _setRatingAsOne,
                        iconSize: _size,
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.all(0),
                      child: IconButton(
                        icon: (
                            this.widget.rating >= 2?
                            Icon(
                              Icons.star,
                              size: _size,
                            )
                                : Icon(
                              Icons.star_border,
                              size: _size,
                            )
                        ),
                        color: Colors.pink[500],
                        onPressed: _setRatingAsTwo,
                        iconSize: _size,
                      ),
                    ),
                    Container(
                      padding: EdgeInsets.all(0),
                      child: IconButton(
                        icon: (
                            this.widget.rating >= 3 ?
                            Icon(
                              Icons.star,
                              size: _size,
                            )
                                : Icon(
                              Icons.star_border,
                              size: _size,
                            )
                        ),
                        color: Colors.pink[500],
                        onPressed: _setRatingAsThree,
                        iconSize: _size,
                      ),
                    ),
                  ],
                ),
              ]
            ),
          ),
        ],
      ),
    );
  }
}