import 'package:flutter/material.dart';
import '../main.dart';
import '../widgets/product/LatestArrivalProductsWidget.dart';

class ProductProvider with ChangeNotifier {
  final List<Product> _products = [];
  List<Product> get getProducts {
    return _products;
  }

  List<Product> findByCategory({required String ctgName}) {
    List<Product> ctgList = _products
        .where((element) => element.name
        .toLowerCase()
        .contains(ctgName.toLowerCase()))
        .toList();
    return ctgList;
  }

  List<Product> searchQuery({
    required String searchText,
    required List<Product> passedList,
  }) {
    final searchList = passedList.where((product) =>
        product.name.toLowerCase().contains(searchText.toLowerCase())).toList();
    return searchList;
  }

}