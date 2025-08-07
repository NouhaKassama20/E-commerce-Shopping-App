import 'dart:core';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import '../../main.dart';
import '../../providers/productProvider.dart';
import '../../widgets/product/LatestArrivalProductsWidget.dart';


class AppelStoreSearchPage extends StatefulWidget {
  @override
  State<AppelStoreSearchPage> createState() => _AppelStorePageState();
}

class _AppelStorePageState extends State<AppelStoreSearchPage> {
  //0
  late TextEditingController searchTextController;
  //1
  List<Product>  productListSearch= [];
  //2
  @override
  void initState() {
    searchTextController= TextEditingController();
    super.initState();
  }

  final List<Product> Macbookproducts = [
    Product("Macbook Pro",
        "Macbook Pro M1 Max 16inch 64/1T", 2000.7,["Space grey","Black"],
        "assets/macbookGrey.jpg",0,3
    ),
    Product("Macbook Air",
        "Macbook Air 2022 M2 8/256", 1050.7,["Blue midnight","Grey"],
        "assets/macbookGold.jpg",0,5
    ),
    Product("Macbook Air",
        "Macbook Air M1 13.3 2020 8/256", 1150.0,["Gold Rose","Silver"],
        "assets/macbookBlue.jpg",0,5
    ),
  ];

  final List<Product> Ipadproducts = [
    Product("Ipad Pro",
        "Ipad Pro M1 5eme gen 128 90%", 13.8,["Space grey","Pink","Yallow"],
        "assets/ipadSilver.jpg",0,5
    ),
    Product("Ipad Pro",
        "Ipad Pro M1 5eme gen 2021 128 100%", 12.5,["Dark grey"],
        "assets/ipadGrey.jpg",0,5
    ),
    Product("Ipad Pro",
        "Ipad Pro M2 6eme gen 2022 2T 87%", 23.5,["Silver","Gold Rose"],
        "assets/ipadDarkGrey.jpg",0,5
    ),
  ];

  final List<Product> Imacproducts = [
    Product("iMac 2025",
        "iMac 2025 M4 16/256", 47.7,["Pink","Silver"],
        "assets/iMacSilver.jpg",0,5
    ),
    Product("Appel iMac 2021",
        "Appel iMac 2021 M1 8GB/512", 22.0,["Dark Grey","White"],
        "assets/iMacPink.jpg",0,5
    ),
    Product("iMac 2015",
        "iMac 2015 i5 1TB/8GB", 10.7,["Silver"],
        "assets/AppeliMacSilver.jpg",0,5
    ),
  ];

  @override
  Widget build(BuildContext context) {
    Size size= MediaQuery.of(context).size;
    //4
    final productProvider = Provider.of<ProductProvider>(context);
    //5
    String? passedCategory= ModalRoute.of(context)!.settings.arguments as String?;
    //6
    final List<Product> productList= passedCategory == null
        ?productProvider.getProducts
        :productProvider.findByCategory(ctgName: passedCategory);
    return GestureDetector(
      onTap: (){
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            passedCategory ?? "Search screen",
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
        body: productList.isEmpty
            ? const Center(
                 child: Text("No product found."),
            )
            :Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextFormField(
                  controller: searchTextController,
                  decoration: InputDecoration(
                    filled: true,
                    contentPadding: EdgeInsets.all(10),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1,
                        color: Colors.transparent,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1,
                        color: Colors.purple,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1,
                        color: Colors.red,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1,
                        color: Colors.red,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    prefixIcon: Icon(
                      IconlyLight.search,
                    ),
                    suffixIcon: IconButton(
                      onPressed: (){
                        setState(() {
                          searchTextController.clear();
                        });
                      },
                      icon: Icon(
                        IconlyLight.closeSquare,
                        color: Colors.red,
                      ),
                    ),
                  ),
                  onFieldSubmitted: (value){
                   print(searchTextController.text);
                  },
                ),
                SizedBox(height: 20),
                Expanded(
                  child: GridView.builder(
                    //padding: EdgeInsets.all(8),
                    //itemCount: searchTextController.text.isNotEmpty
                        //? productListSearch.length
                        //: productList.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2, // 2 columns
                      childAspectRatio: 0.7, // Width/height ratio (adjust as needed)
                      mainAxisSpacing: 8, // Vertical spacing
                      crossAxisSpacing: 8, // Horizontal spacing
                    ),
                    itemBuilder: (context, index) {
                      final product = searchTextController.text.isNotEmpty
                          ? productListSearch[index]
                          : productList[index];

                      return ProductWidget(
                        productImage: product.image,
                        productTitle: product.name,
                        productPrice: product.price,
                        description: product.description,
                        color: product.color,
                        category: "category", // Consider using product.category if available
                        rating: product.rating,
                      );
                    },
                  ),
                )
              ],
            ),
          ),
      ),
    );
  }
}