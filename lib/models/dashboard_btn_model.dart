import 'package:flutter/material.dart';
import '../screens/inner_screens/Home_screen_for_editing.dart';
import '../screens/inner_screens/add_new_product.dart';


class DashboardButtonsModel {
  final String text, imagePath;
  final Function onPressed;

  DashboardButtonsModel({
    required this.text,
    required this.imagePath,
    required this.onPressed,
  });

  static List<DashboardButtonsModel> dashboardBtnList(BuildContext context) => [
    DashboardButtonsModel(
      text: "Add a new product",
      imagePath: "assets/dashboard/add.png",
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => UploadProductScreen(),
          ),
        );
      },
    ),
    DashboardButtonsModel(
      text: "Edit a product",
      imagePath: "assets/dashboard/edit.png",
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => homePage(),
          ),
        );
      },
    ),
    DashboardButtonsModel(
      text: "Delete a product",
      imagePath: "assets/dashboard/delete.png",
      onPressed: () {
        //Navigator.pushNamed(context, OrdersScreenFree.routeName);
      },
    ),
  ];
}