import 'package:flutter/material.dart';
import 'package:online_stores_app/screens/inner_screens/dashboard_screen.dart';
import 'package:shimmer/shimmer.dart';
import '../../main.dart';
import '../../providers/wishlist_provider.dart';
import '../../services/methods.dart';
import '../../widgets/EmptyBagWidget.dart';
import '../../widgets/product/LatestArrivalProductsWidget.dart';
import '../../widgets/product/wishList_products.dart';
import 'package:provider/provider.dart';



class wishListScreen extends StatefulWidget {
  const wishListScreen({super.key,this.title="This is the title"});
  final String title;

  @override
  State<wishListScreen> createState() => wishListScreenState();
}

class wishListScreenState extends State<wishListScreen> {
  @override
  Widget build(BuildContext context) {
    final wishlistProvider = context.watch<WishlistProvider>();
    Size size= MediaQuery.of(context).size;
    return wishlistProvider.getWishlistItems.isEmpty?
    Scaffold(
      appBar: AppBar(
        title: Text(
          "WishList(${wishlistProvider.getWishlistItems.length})",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: Padding(
          padding: const EdgeInsets.all(10.0),
          child: IconButton(
              onPressed: (){
                Navigator.pop(context);
              },
              icon: Icon(Icons.arrow_back_ios),
          ),
        ),
      ),
      body: EmptyBagWidget(
        title: 'Your Wishlist is Empty',
        subtitle: 'Explore products and add them to your wishlist!',
        buttonText: 'Shop Now',
        onButtonPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => homePage(title: '',),
            ),
          );
        },
        imagePath: 'assets/wishlist/basket.png',
      ),
    ) :Scaffold(
      appBar: AppBar(
        title: Text(
          "WishList(${wishlistProvider.getWishlistItems.length})",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Image.asset("assets/dashboard/shoppingCart.png",
          ),
        ),
        actions: [
          IconButton(
              onPressed: (){
                    MyAppMethods.showErrorORWarningDialog(
                    isError:false,
                    context: context,
                    subtitle: "Remove items",
                    fct:() {wishlistProvider.clearLocalWishlist();});
              },
              icon: Icon(
              Icons.delete_forever_rounded,
              color: Colors.red,
              ),
          ),
        ],
      ),
      body: GridView.builder(
        itemCount: wishlistProvider.getWishlistItems.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.8, // Adjust this ratio as needed
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
        ),
        itemBuilder: (context, index) {
          return ProductWidget(
            productTitle: wishlistProvider.getWishlistItems.values.toList()[index].productName,
            productImage: wishlistProvider.getWishlistItems.values.toList()[index].productImage,
            productPrice: wishlistProvider.getWishlistItems.values.toList()[index].productPrice,
            category: "",
            color: [],
            description: "",
            rating: 0,
          );
        },
      )
    );
  }
}