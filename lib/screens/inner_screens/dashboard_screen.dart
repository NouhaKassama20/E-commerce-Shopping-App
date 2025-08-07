import 'package:flutter/material.dart';


import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../models/dashboard_btn_model.dart';
import '../../widgets/dashboard_btn_widget.dart';

class DashboardScreen extends StatefulWidget {
  @override
  State<DashboardScreen> createState() => DashboardScreenState();
}

class DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: Text(
            "Dashboard Screen",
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
      ),
      body:GridView.count(
          crossAxisCount: 2,
          childAspectRatio: 1,
          children: List.generate(
                   3,
                  (index)=>Padding(
                      padding: EdgeInsets.all(8),
                      child: DashboardBtnWidget(
                        title: DashboardButtonsModel.dashboardBtnList(context)[index].text,
                        imagePath: DashboardButtonsModel.dashboardBtnList(context)[index].imagePath,
                        Onpressed: DashboardButtonsModel.dashboardBtnList(context)[index].onPressed,
                      ),
                  ),
          )
      )
    );
  }
}