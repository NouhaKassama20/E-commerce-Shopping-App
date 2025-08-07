import 'package:flutter/material.dart';

class AppCategories{

  static List<String> categoriesList = [
    "Laptops",
    "Ipads",
    "IMac",
    "Blood Prossure",
    "Glucoze monitor",
    "ECG machines",
  ];

  static List<DropdownMenuItem<String>>? get categoriesDropdownList{
    List<DropdownMenuItem<String>>? menuItems =  List<DropdownMenuItem<String>>.generate(
            categoriesList.length,
            (index)=>DropdownMenuItem(
                value: categoriesList[index],
                child: Text(
                  categoriesList[index],
                )
            ),
    );
    return menuItems;
  }

}