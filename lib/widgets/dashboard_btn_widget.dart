import 'package:flutter/material.dart';

class DashboardBtnWidget extends StatelessWidget {
  final String title, imagePath;
  final Function Onpressed;
  const DashboardBtnWidget({super.key,
       required this.title,
       required this.imagePath,
       required this.Onpressed}
      );

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        Onpressed();
      },
      child: Card(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image.asset(
              imagePath,
              height: 55,
              width: 55,
            ),
            SizedBox(
              height: 15,
            ),
            Text(
              title,
              style: TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }

}